# Gameplay loop — Deepstar Foundry

> **Versión:** 1.10.0  
> **Estado:** Progresión híbrida, escala voxel y minería combinada aprobadas; ciclo principal en desarrollo.  
> **Fecha:** 10 de diciembre de 2026  
> **Entregable activo:** definir el ciclo principal del juego.

## 1. Objetivo

Definir cómo se conectan la exploración en primera persona, la extracción de recursos, la construcción, la automatización, el escáner, la investigación y la expansión.

La intención es que Deepstar Foundry no se sienta como dos juegos separados. La exploración debe ayudar a desarrollar la fábrica y la fábrica debe ampliar las posibilidades de exploración.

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

1. **Explorar:** recorrer el mundo en primera persona como el robot humanoide de dos metros.
2. **Descubrir:** localizar vetas, recursos, muestras y puntos de interés.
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

La partida comienza con una cinemática: una cápsula aterriza en el planeta, se abre y de ella sale el robot humanoide de dos metros. En cuanto el robot sale de la cápsula, la cámara pasa al control del jugador y comienza el gameplay.

La cinemática presenta la premisa sin convertir el comienzo en una secuencia larga de historia. No se han definido diálogos ni personajes adicionales.

### Primer arco jugable ilustrativo

1. Tras salir de la cápsula, el robot toma control y explora el área inmediata.
2. Encuentra materiales y vetas accesibles; aprende a extraer manualmente.
3. Si el inventario tiene espacio, los recursos extraídos se guardan automáticamente. Si no, quedan en el suelo como objetos recogibles.
4. Construye o utiliza una instalación de procesamiento inicial.
5. Desarrolla la primera máquina minera; la máquina acumula producción en su buffer interno.
6. Conecta una salida logística y los recursos pasan automáticamente al siguiente sistema.
7. Fabrica las piezas para construir el primer escáner.
8. El escáner revela información del entorno y ayuda a localizar nuevos recursos o descubrimientos.
9. La fábrica procesa los hallazgos y permite investigar tecnologías que abren nuevas zonas y capacidades.

Este arco sigue siendo una hipótesis de diseño. Los recursos concretos, recetas, tipo de energía, tutorial, peligros y equilibrio se definirán en decisiones posteriores.

## 7. Reglas de diseño que deben proteger el ciclo

- No obligar al jugador a repetir tareas manuales que ya puede automatizar de forma razonable.
- Cada nueva máquina debe resolver un problema o abrir una posibilidad reconocible.
- La exploración debe ofrecer algo más que depósitos de mayor tamaño.
- La fábrica debe tener objetivos más interesantes que producir materiales sin propósito.
- El escáner debe evolucionar de forma útil y visible.
- La progresión debe ofrecer objetivos cercanos y objetivos de largo plazo.
- No introducir enemigos, hambre, combate, multijugador u otros sistemas sin una decisión de diseño específica.
- No definir cantidades, tiempos de fabricación ni balance antes de probar el ciclo.

## 8. Criterios para completar el diseño del gameplay loop

El diseño del gameplay loop podrá considerarse aprobado cuando:
1. El propietario haya elegido el modelo principal de progresión (A, B o C), o una alternativa acordada.
2. La relación entre exploración, fábrica, investigación y escáner esté descrita con claridad.
3. El primer arco jugable tenga un principio, una primera automatización y un siguiente objetivo claro.
4. El ciclo explique cómo se amplían las capacidades sin definir prematuramente todos los sistemas secundarios.
5. La decisión y el ciclo aceptado estén registrados en el GDD y en el registro de decisiones.

## 9. Decisión registrada

**Elegida: opción C — progresión híbrida.**

El propietario confirmó que el progreso debe surgir de la combinación entre descubrimientos de exploración y capacidad industrial para convertirlos en nuevas tecnologías.

La decisión queda registrada como D-016 en `docs/DECISIONS.md` y se incorpora al GDD.

La escala del terreno también está aprobada: cada bloque de terreno mide 1 × 1 × 1 metro. Las máquinas y otros objetos pueden utilizar geometría submétrica. Esta decisión está registrada como D-017.


## 10. Siguiente decisión del gameplay loop: distribución y extracción de minerales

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
- Encontrar una veta puede convertirse en una oportunidad para construir una nueva instalación.
- El escáner puede localizar y analizar vetas conocidas y ayudar a planificar redes mineras.
- La progresión pasa de minería manual a operaciones industriales sin separar ambos sistemas.

**Desventajas**
- Hay que definir la relación entre los bloques visibles, la reserva de mineral y la tasa de extracción de las máquinas.
- Es más complejo que usar nodos sencillos.
- Debemos evitar que la automatización obligue al jugador a excavar manualmente grandes cantidades antes de poder instalar maquinaria.

### Recomendación del equipo

**Recomiendo C: modelo combinado.**

Es el enfoque que mejor encaja con la identidad de Deepstar Foundry: el terreno voxel hace que la búsqueda y extracción de mineral sea tangible, mientras que la fábrica permite explotar depósitos a mayor escala.

Una regla inicial que propongo: la minería manual sirve para obtener recursos, muestras y descubrir la composición del terreno; la minería industrial sirve para sostener una producción continua y ampliar la fábrica. No todas las vetas tienen que convertirse automáticamente en minas industriales: debe haber espacio para depósitos pequeños, recursos raros y hallazgos especiales.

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

La progresión resultante es: detectar indicios → investigar el terreno → descubrir una veta → extraer una muestra o cantidad inicial → evaluar su utilidad → instalar una explotación → transportar y procesar el mineral → utilizar la producción para ampliar la industria y desbloquear nuevas capacidades.

No todos los descubrimientos tienen que justificar una mina. Una veta pequeña o rara puede ser valiosa por sus muestras o por una receta concreta; una concentración abundante puede justificar una instalación permanente.

### Siguiente decisión: cómo interactúa la minería industrial con el terreno voxel

La decisión combinada define que existen vetas físicas y maquinaria industrial. El propietario añadió una precisión importante: una veta se compone de bloques voxel; al extraer manualmente un bloque, este entrega una o varias unidades de mineral, mientras que la veta completa puede contener una reserva agregada enorme para la producción industrial.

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

Esta recomendación no decide todavía si las cintas deben ser el único medio de transporte, si existirán tuberías, vehículos, drones, contenedores o conexiones directas entre máquinas. Esas posibilidades se evaluarán cuando la logística sea el siguiente entregable activo.

### Decisión registrada — D-022

El propietario eligió **C: depósito interno más salida logística**. La máquina puede producir sin conexión hasta que se llene su buffer. Al conectarse una salida compatible, transfiere recursos automáticamente. Si el buffer se llena, se detiene e informa del motivo.

## 13. Recogida manual e inventario — D-023

Al picar manualmente, los recursos se añaden directamente al inventario cuando hay espacio. Si no hay espacio, el material queda suelto en el mundo. Cuando el robot vuelve a tener espacio y se acerca, el objeto se recoge automáticamente.

La regla concreta para un lote que excede parcialmente la capacidad disponible (llenar el espacio restante y dejar el sobrante, o dejar el lote completo en el suelo) sigue pendiente de concretar en el diseño del inventario.

## 14. Personaje, introducción y lore — D-024 y D-025

El personaje jugable es un robot humanoide de dos metros. La partida comienza con una cinemática corta: una cápsula aterriza, se abre y el robot sale; a continuación el jugador toma el control.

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

El propietario ha definido que el robot está formado por módulos corporales y no utiliza picos ni hachas convencionales. La mano tiene forma humanoide por defecto y, si se instala un módulo de taladro, se transforma automáticamente al iniciar la minería de hierro.

### Investigación y precedentes

- **Reboop:** su página de Steam presenta robots a los que se les pueden intercambiar brazos especializados para tareas como cortar, perforar o agarrar. Es un precedente de que el jugador entienda las extremidades como equipamiento y especialización. Fuente: https://store.steampowered.com/app/3211730/Reboop/
- **Diferencia para Deepstar Foundry:** en nuestro diseño, el módulo instalado no obliga a llevar una herramienta en la mano ni a seleccionarla manualmente. La extremidad humanoide despliega el módulo automáticamente cuando detecta una acción compatible.
- **Viabilidad técnica:** Godot ofrece Skeleton3D para jerarquías y animaciones esqueléticas, y BoneAttachment3D para adjuntar objetos a un hueso y seguir su transformación. Si elegimos Godot, estos mecanismos pueden servir de base para animar el taladro que sale de la mano. Fuentes: https://docs.godotengine.org/en/4.7/classes/class_skeleton3d.html ; https://docs.godotengine.org/en/stable/classes/class_boneattachment3d.html

### Propuesta de funcionamiento

1. El jugador instala un módulo en una parte compatible del robot.
2. El robot conserva la mano humanoide en su estado normal para interacciones comunes.
3. Al iniciar una tarea compatible —por ahora, minar hierro con el módulo de taladro instalado— la mano cambia automáticamente a la forma funcional del módulo.
4. La animación muestra el despliegue y funcionamiento de la herramienta integrada.
5. Al terminar la tarea, la mano vuelve automáticamente a su forma humanoide.

La instalación, retirada, almacenamiento, compatibilidad entre módulos, mejoras y posibles limitaciones todavía deben definirse.

### Recomendación del equipo

Recomiendo tratar los módulos como **equipamiento corporal instalado**, no como herramientas intercambiables que el robot sostiene. El cambio de forma debe ser automático cuando la acción y el módulo sean compatibles. Esto mantiene la identidad del protagonista y evita añadir al control táctil un botón para cambiar entre pico, hacha y taladro.

Esta recomendación coincide con la regla automática de la mano-taladro aprobada; los detalles de gestión de módulos siguen abiertos.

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

Esta decisión conecta los dos módulos iniciales del robot con la primera fundición: el taladro obtiene minerales y el módulo de tala permite obtener el combustible inicial.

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

## 21. Base de recursos del planeta principal: hierro y cobre como metales principales — D-036

El propietario ha definido que **hierro y cobre serán los dos metales principales** del planeta y de la progresión industrial. Esta decisión no equivale a aprobar ya placas, barras o engranajes: primero debemos diseñar los recursos naturales, sus funciones, las etapas de descubrimiento y las cadenas de transformación.

### 21.1 Qué aprendemos de los referentes

- **Factorio:** su guía inicial recomienda que el área de aparición tenga hierro, cobre, piedra y carbón a una distancia razonable; el agua es conveniente para la energía de vapor. El hierro domina parte del arranque, pero el cobre se vuelve cada vez más importante al avanzar hacia electricidad y electrónica. La guía también distingue la frecuencia, tamaño y riqueza de los depósitos, por lo que no todos los mapas tienen que ofrecer recursos idénticos en idéntica cantidad. Fuente: https://wiki.factorio.com/Quick_Start_Guide
- **Satisfactory:** separa hierro, cobre y caliza en cadenas con papeles diferentes. La progresión incorpora barras, placas, cables, hormigón y otros materiales mediante hitos, y el escáner va habilitando la localización de nuevos recursos. Fuentes: https://satisfactory.wiki.gg/wiki/Progression ; https://satisfactory.wiki.gg/wiki/Resource_Scanner
- **Realidad material:** el hierro es la base de muchos materiales estructurales; el cobre destaca por su conductividad y por su uso en cableado, generación eléctrica, electrónica y maquinaria. La caliza se utiliza para cemento, y la sílice para vidrio. Fuentes: https://www.usgs.gov/centers/national-minerals-information-center/copper-statistics-and-information/ ; https://www.usgs.gov/programs/mineral-resources-program/do-we-take-minerals-granted
- **Coherencia planetaria:** los planetas rocosos pueden tener corteza de silicatos y estructuras internas con hierro y otros metales. Esto permite que la geología ficticia del planeta sea reconocible sin convertir el juego en un simulador geológico. Fuente: https://www.planetary.org/articles/what-are-planets-made-of

### 21.2 Roles propuestos para los dos metales principales

| Metal | Rol industrial propuesto | Por qué debe tener identidad propia |
|---|---|---|
| Hierro | Estructuras, soportes, maquinaria, mecanismos y aleaciones resistentes. | Es la base física de la expansión y de la construcción industrial. |
| Cobre | Conductores, bobinas, sensores, componentes del escáner, electrónica y futuros sistemas eléctricos. | Abre una rama tecnológica distinta de la fabricación mecánica. |

**Coherencia importante:** aunque la red eléctrica se desbloquee más adelante, el cobre debería tener un uso temprano. Una posibilidad es que intervenga en el escáner, sensores o módulos del robot, sin exigir que la primera fundición o las primeras máquinas ya funcionen con electricidad. Esta función temprana es una propuesta, no una receta aprobada.

### 21.3 Separar recursos naturales, materiales procesados y componentes

No debemos tratar todos los nombres como si fueran lo mismo:

1. **Recursos naturales:** mena de hierro, mena de cobre, madera, roca, carbón, caliza, cuarzo, agua, etc.
2. **Materiales procesados:** lingotes de hierro y cobre, cemento/concreto, vidrio, combustibles preparados o aleaciones.
3. **Componentes fabricados:** placas, barras, cables, engranajes, carcasas, sensores, motores y circuitos.

El primer catálogo de componentes debe derivarse de las máquinas y sistemas que realmente vamos a construir. Por eso, la decisión anterior de elegir inmediatamente placas o barras queda aparcada hasta que cerremos la arquitectura de recursos.

### 21.4 Tres propuestas para los recursos complementarios del planeta

El hierro y el cobre están aprobados en las tres alternativas. La elección se refiere a qué otros recursos naturales forman parte de la base industrial del planeta y cuándo se descubren.

#### Opción A — Catálogo inicial muy reducido

**Disponibles durante el arranque:**
- Mena de hierro.
- Mena de cobre.
- Madera.
- Roca/piedra común.

**Posteriormente:** carbón y otros minerales se incorporan cuando se necesiten.

**Ventajas**
- El comienzo resulta fácil de comprender.
- Hay pocas materias primas que aprender y organizar.
- Permite probar muy pronto la primera cadena de producción.

**Desventajas**
- La piedra tendría que cubrir demasiadas funciones de construcción.
- La progresión puede quedarse corta si no introducimos recursos de apoyo pronto.
- El cobre necesita una función temprana muy bien diseñada para no quedar almacenado sin uso.

#### Opción B — Catálogo equilibrado con descubrimiento progresivo

**Recursos de arranque:**
- Mena de hierro.
- Mena de cobre.
- Madera.
- Roca/piedra común.

**Primera expansión industrial:**
- Carbón: combustible adicional y fuente de carbono para procesos metalúrgicos posteriores.
- Caliza: materia prima para cemento/concreto y construcción industrial.
- Agua: recurso ambiental que puede alimentar lavado, refrigeración u otros procesos cuando se introduzcan fluidos.

**Progresión intermedia:**
- Cuarzo/sílice: vidrio, óptica y componentes de sensores.
- Azufre: rama de química y materiales especializados.

**Progresión avanzada o según necesidades del final:**
- Hidrocarburos/petróleo: polímeros, lubricantes y combustibles procesados.
- Bauxita/aluminio: estructuras ligeras y maquinaria avanzada.
- Níquel u otros metales especiales: aleaciones y componentes de alta tecnología, solo si una cadena concreta los justifica.

**Ventajas**
- Mantiene hierro y cobre como metales centrales.
- Cada recurso de apoyo tiene una función distinta.
- La exploración descubre nuevas materias primas a medida que el jugador necesita ampliar su industria.
- La madera permite el combustible inicial; el carbón ofrece una evolución energética y metalúrgica.
- La caliza, el cuarzo y los recursos químicos permiten progresión de construcción, sensores y procesos avanzados.
- No hace falta presentar todo el catálogo al jugador desde el principio.

**Desventajas**
- Requiere planificar cuidadosamente cuándo aparece cada recurso.
- Debemos evitar que un material tenga una única receta inútil o que haya recursos redundantes.
- La presencia de cada recurso debe justificarse en la geología, la progresión o los objetivos finales.

#### Opción C — Catálogo industrial amplio desde el comienzo

El jugador puede encontrar hierro, cobre, carbón, caliza, cuarzo, azufre, hidrocarburos y otros minerales desde las primeras etapas.

**Ventajas**
- Mucha libertad de exploración y planificación desde el principio.
- El mundo parece rico en posibilidades desde la primera partida.
- Los jugadores pueden diseñar fábricas muy distintas.

**Desventajas**
- Sobrecarga de recursos, recetas e información desde los primeros minutos.
- Hace más difícil enseñar el ciclo principal.
- Reduce el impacto de descubrir nuevos materiales.
- Es probable que muchos recursos no tengan utilidad inmediata y se acumulen sin propósito.

### 21.5 Recomendación del equipo

**Recomiendo B: catálogo equilibrado con descubrimiento progresivo.**

Es el punto medio más coherente para Deepstar Foundry. Define dos metales centrales, conserva la madera y la roca como recursos básicos, y reserva recursos como carbón, caliza, cuarzo, azufre, hidrocarburos y bauxita para cuando el gameplay necesite nuevas funciones industriales.

No propongo que todos esos recursos sean obligatorios en la versión 1.0.0. Cada uno tendrá que superar una pregunta: ¿qué nueva posibilidad abre y qué cadena justifica que exista? Si no aporta una función clara, no lo añadiremos.

### 21.6 Condiciones que debemos resolver después de elegir la base de recursos

- Confirmar qué recursos estarán disponibles cerca de la cápsula y cuáles se descubrirán en zonas nuevas o capas profundas.
- Definir si el módulo básico de picar permite extraer desde el inicio tanto hierro como cobre. El diseño actual garantiza la minería de hierro; el acceso inicial al cobre aún debe confirmarse.
- Definir el primer uso industrial del cobre antes de la red eléctrica.
- Decidir qué recursos se representan como bloques/vetas y cuáles como fluidos o depósitos distintos.
- Diseñar las primeras cadenas de procesamiento a partir de las necesidades reales de máquinas, módulos y construcciones.
- Solo después elegir componentes como placas, barras, cables o engranajes y asignarles recetas.

### Decisión pendiente

- **A:** catálogo inicial reducido: hierro, cobre, madera y piedra.
- **B:** catálogo equilibrado: los cuatro anteriores, más carbón, caliza y agua en la primera expansión; cuarzo, azufre y recursos avanzados más adelante.
- **C:** catálogo amplio de minerales y recursos disponible desde las primeras etapas.

**Recomendación: B. Pendiente de elección del propietario.**

## 22. Decisiones para una etapa posterior

Más adelante definiremos el catálogo de combustibles procesados, la fabricación avanzada, la red eléctrica completa, los módulos corporales y las recetas específicas. Esos detalles no deben interrumpir el cierre del primer ciclo de extracción, fundición, fabricación y automatización.
