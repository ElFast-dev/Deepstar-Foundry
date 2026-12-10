# Gameplay loop — Deepstar Foundry

> **Versión:** 0.7.0  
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

1. **Explorar:** recorrer el mundo en primera persona y reconocer lugares, formaciones y recursos.
2. **Descubrir:** localizar depósitos, materiales, señales o puntos de interés que abran posibilidades.
3. **Extraer:** obtener recursos manualmente al principio y después utilizar maquinaria.
4. **Procesar y fabricar:** convertir recursos en materiales y componentes útiles.
5. **Construir:** colocar máquinas, instalaciones y sistemas logísticos.
6. **Automatizar:** conectar extracción, transporte y procesamiento para reducir trabajo manual y aumentar producción.
7. **Investigar:** combinar descubrimientos de campo con capacidad industrial para desbloquear nuevas tecnologías.
8. **Ampliar capacidades:** mejorar herramientas, maquinaria y escáner para acceder a nuevas zonas y posibilidades.
9. **Explorar más lejos o más profundo:** utilizar la tecnología conseguida para encontrar recursos y descubrimientos nuevos.
10. **Repetir a mayor escala:** construir una infraestructura más avanzada y preparar los grandes objetivos del planeta.

## 6. Primer arco jugable ilustrativo

Como primera hipótesis de experiencia, el arco inicial podría ser:

1. El jugador comienza con herramientas básicas y necesita localizar un recurso cercano.
2. Extrae una cantidad limitada manualmente y aprende para qué se utiliza.
3. Construye una instalación de procesamiento sencilla.
4. Coloca la primera máquina de extracción y consigue producir automáticamente.
5. Fabrica las piezas para construir el primer escáner.
6. El escáner revela información limitada del entorno y permite planificar mejor la expansión.
7. El jugador encuentra un nuevo descubrimiento o recurso que requiere tecnología adicional.
8. Amplía la fábrica, procesa nuevos materiales e investiga una mejora.
9. La mejora permite explorar una zona o profundidad que antes no estaba disponible.

Este arco es ilustrativo: todavía no define la historia inicial, los recursos concretos, las recetas, el tipo de energía, los peligros ni el contenido del tutorial.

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

## 11. Siguiente decisión del gameplay loop: situación inicial del jugador

El modelo de progresión híbrida, la minería combinada y la excavación industrial física por etapas ya están elegidos. Ahora debemos decidir desde qué situación comienza el jugador. Esta decisión afecta al tono, al primer objetivo, al tutorial y a cómo se presenta la primera automatización.

### Hallazgos comparativos

- **Factorio:** el tutorial comienza con el jugador obteniendo recursos para fabricar y colocar una perforadora de combustible y un horno. La guía de inicio enfatiza que los recursos iniciales deben estar suficientemente cerca para que la primera logística no sea frustrante.
  - https://wiki.factorio.com/Tutorial
  - https://wiki.factorio.com/Tutorial%3AQuick_start_guide
- **Satisfactory:** el onboarding utiliza una cápsula de aterrizaje, equipo inicial y una secuencia de objetivos que lleva al jugador a desmontar la cápsula, buscar mineral, construir el HUB y desbloquear progresivamente máquinas y herramientas.
  - https://satisfactory.wiki.gg/wiki/Onboarding
  - https://satisfactory.wiki.gg/wiki/Milestones

### Opción A — Comenzar prácticamente desde cero

El jugador aparece en el planeta con muy pocas herramientas y debe recolectar materiales básicos antes de fabricar su primer equipo.

**Ventajas:** sensación fuerte de empezar desde abajo; aprendizaje orgánico; la primera máquina se siente como un logro.

**Desventajas:** puede alargar demasiado la fase manual; en móvil, repetir recolección inicial puede resultar tedioso; retrasa la promesa industrial del juego.

### Opción B — Llegar en una cápsula o módulo de aterrizaje recuperable

El jugador comienza tras aterrizar en el planeta. Puede recuperar algunos materiales y herramientas del módulo, pero no recibe una fábrica funcional. Debe explorar alrededor, conseguir recursos adicionales, reparar o fabricar herramientas y construir la primera instalación.

**Ventajas:** ofrece una razón narrativa para estar allí; da un punto de partida físico; permite enseñar exploración, recolección y construcción; el módulo puede convertirse en el primer proyecto del jugador sin regalarle una fábrica.

**Desventajas:** requiere una introducción narrativa y un módulo que no se convierta en una lista de tareas arbitrarias; hay que evitar que la recuperación de piezas sea un trámite.

### Opción C — Comenzar con un pequeño puesto de investigación ya instalado

El jugador llega a un puesto básico con energía limitada, una mesa de fabricación y algunos sistemas funcionales o dañados. La primera tarea es ampliar y conectar la instalación.

**Ventajas:** permite entrar antes en construcción, investigación y automatización; facilita presentar el escáner como tecnología del puesto.

**Desventajas:** reduce la experiencia de empezar desde cero; puede hacer que el jugador herede una infraestructura sin comprenderla; menos espacio para descubrir los fundamentos por sí mismo.

### Recomendación

Recomiendo **B: cápsula o módulo de aterrizaje recuperable**. Da un comienzo reconocible, justifica los recursos iniciales y permite que la primera automatización sea una conquista del jugador. Para mantener el ritmo, el módulo debería proporcionar herramientas básicas y materiales limitados, pero no una máquina extractora ni una cadena productiva completa.

Esta es una recomendación pendiente de elección del propietario.

### Recomendación del equipo

Recomendamos B: cápsula o módulo de aterrizaje recuperable. Es una entrada natural a la fantasía de exploración y construcción: el jugador llega sin una fábrica resuelta, pero con un pequeño conjunto de herramientas y materiales que permiten comenzar a actuar. La cápsula puede servir como primer punto seguro, almacenamiento inicial y objetivo de reparación o recuperación, sin convertirse en una base industrial gratuita.

La recomendación no decide la historia del personaje, quién lo envió ni si existe una narrativa extensa. Tampoco significa que la cápsula tenga que ser el hogar permanente del jugador.

### Decisión pendiente

Elegir A, B o C para la situación inicial. La siguiente fase deberá concretar el primer objetivo jugable y el conjunto exacto de herramientas/materiales iniciales, una vez aprobada la situación de partida.
