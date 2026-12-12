# Catálogo de recursos y materiales — Deepstar Foundry

> Estado: documento de trabajo para R-021; propuesta, no catálogo definitivo.
> GDD de referencia: 1.65.0. Decisiones base: D-036, D-037, D-045, D-070 y D-071.
> Idiomas: español latinoamericano (es-419) e inglés (en).

## 1. Propósito

Organizar recursos, materiales procesados, componentes y sistemas industriales para evitar nombres inconsistentes y cadenas artificialmente largas. Este documento no aprueba recursos nuevos, recetas, cantidades, tiempos, máquinas ni tecnologías.

**Cada material debe tener una función concreta y justificar su complejidad (D-072).** No se incorpora un objeto solo porque exista en la industria real o porque otro juego lo utilice. Se prioriza un catálogo más pequeño, legible, coherente y bien integrado frente a una lista extensa de materiales redundantes o sin función.

## 2. Familias funcionales del catálogo

| Familia funcional | Qué representa | Ejemplos candidatos |
|---|---|---|
| Fuente natural del mundo | Formación geológica, vegetal o fluida que existe antes de la extracción o recolección; no es un objeto de inventario por defecto. | Yacimiento mineral / Mineral deposit; veta / vein; manto de carbón / coal seam; árbol / tree; cuerpo de agua / body of water. |
| Recurso extraído o recolectado | Producto que el jugador obtiene del mundo y puede almacenar, transportar o consumir. | Mineral de hierro / Iron ore; Mineral de cobre / Copper ore; Carbón / Coal; Piedra / Stone; Madera / Wood; Agua / Water si se implementa como fluido. |
| Producto de preparación o beneficio (opcional) | Material resultante de preparar, clasificar o concentrar un recurso. | Mineral triturado / Crushed ore; material lavado / Washed ore; concentrado de cobre / Copper concentrate. |
| Material industrial procesado | Sustancia transformada mediante procesos térmicos, químicos o físicos. | Lingote de hierro / Iron ingot; Lingote de cobre / Copper ingot; acero / steel; vidrio / glass; cemento / cement; concreto / concrete; polímero / polymer. |
| Material semielaborado | Material procesado con una forma que facilita fabricación, montaje o construcción. | Placa de hierro / Iron plate; barra o varilla / bar or rod; alambre / wire; cable / cable; tubo / pipe; perfil estructural / structural profile. |
| Componente fabricado | Pieza que cumple una función mecánica, eléctrica, electrónica o estructural definida. | Engranaje / Gear; bobina / Coil; circuito electrónico / Electronic circuit; carcasa / Housing; mecanismo / Mechanism. |
| Conjunto, equipo o máquina | Producto integrado que cumple una función completa; puede ser portátil, instalable o colocable en el mundo. | Módulo del robot / Robot module; sensor ensamblado / Assembled sensor; unidad de control / Control unit; máquina / Machine. |

Estas familias **no forman una secuencia obligatoria**. Una cadena puede saltarse etapas si no aportan una decisión útil. Los subproductos y residuos se registran como salidas laterales, no como una fase universal.

El estado físico y el tipo de transporte son atributos independientes de la familia: un producto puede ser sólido, líquido o gaseoso y necesitar inventario, depósito, tubería o recipiente. La energía es un flujo o reserva cuantificada del sistema, no un objeto material que deba circular automáticamente por el inventario. El nombre de una fuente natural tampoco tiene que coincidir con el nombre del objeto extraído: D-070 ya distingue el bloque Roca común del producto Piedra.

## 3. Catálogo de recursos de referencia

D-037 aprueba la organización general del catálogo, no la inclusión obligatoria de todos los candidatos en la versión 1.0.0.

| Etapa | Recurso | English | Función que debe justificarlo |
|---|---|---|---|
| Base inicial | Mineral de hierro | Iron ore | Mecánica, estructuras, maquinaria y componentes resistentes. |
| Base inicial | Mineral de cobre | Copper ore | Conductividad, sensores, electrónica y módulos del robot. |
| Base inicial | Madera | Wood | Recurso vegetal y combustible inicial. |
| Base inicial | Piedra | Stone | Construcción y posibles materiales de obra; papel exacto pendiente. |
| Primera expansión | Carbón | Coal | Combustible y posible insumo metalúrgico avanzado. |
| Primera expansión | Caliza | Limestone | Candidata para cal, cemento y materiales de construcción. |
| Primera expansión | Agua | Water | Fluido de proceso: lavado, refrigeración, vapor u otras funciones justificadas. |
| Intermedia | Cuarzo | Quartz | Recurso mineral candidato para materiales silíceos y vidrio; una ruta de silicio elemental sería distinta y más avanzada. |
| Intermedia | Azufre | Sulfur | Insumo de química industrial si existen procesos que lo necesiten. |
| Avanzada | Petróleo crudo | Crude oil | Fluido natural para rutas de combustibles, lubricantes y materias primas petroquímicas. |
| Avanzada | Bauxita | Bauxite | Fuente mineral para producir alúmina y aluminio. |
| Avanzada | Mineral de níquel | Nickel ore | Recurso natural candidato para producir níquel metálico y, si se justifica, aleaciones o componentes especializados. |

No confundir que un recurso exista geológicamente con que el jugador pueda localizarlo, extraerlo, procesarlo o conocerlo desde el comienzo. D-038 establece que los recursos incluidos existen desde la generación. «Primera expansión» describe aquí el ritmo de descubrimiento/experiencia, no un bloqueo tecnológico: el Carbón ya existe en el mundo y el Módulo de minería inicial puede extraerlo si el jugador lo encuentra (D-033, D-038 y D-039).

### 3.1 Evaluación preliminar de prioridad y función

La siguiente evaluación no incorpora recursos al juego ni modifica D-037. Sirve para decidir qué candidatos merecen ocupar espacio en la progresión cuando se diseñen las primeras máquinas y recetas.

| Recurso candidato | Prioridad recomendada | Función exclusiva que debe aportar | Riesgo que debe evitarse |
|---|---|---|---|
| Mineral de hierro / Iron ore | Esencial, ciclo inicial | Metal base para estructuras y maquinaria mecánica. | Exigir demasiados semielaborados antes de fabricar la primera máquina. |
| Mineral de cobre / Copper ore | Esencial, ciclo inicial | Electrónica y sensores tempranos antes de la red eléctrica; posteriormente cableado, motores y redes. | Convertirlo en otro metal estructural intercambiable con hierro o exigir una red eléctrica demasiado pronto. |
| Madera / Wood | Esencial, ciclo inicial | Recurso vegetal, combustible inicial y material recolectable desde el comienzo. | Forzar carbonización o tablones antes de que exista una ventaja funcional. |
| Piedra / Stone | Esencial como salida básica; función por cerrar | Recurso abundante de la excavación que puede sostener construcción, obra o recetas minerales simples. | Que el jugador acumule grandes excedentes sin almacenamiento, uso o salida razonable. |
| Carbón / Coal | Expansión temprana por descubrimiento | Combustible fósil y posible insumo para metalurgia posterior; existe desde generación y puede extraerse con el módulo inicial al localizarlo. | Bloquearlo por tecnología o convertirlo en sinónimo de carbón vegetal, coque o carbono. |
| Caliza / Limestone | Condicional, primera expansión | Materia prima para materiales de construcción o procesos concretos. | Añadir cal, clínker y cemento como tres ítems obligatorios si uno o dos productos bastan para el gameplay. |
| Agua / Water | Condicional, primera expansión | Fluido de proceso, refrigeración, mezcla o tratamiento cuando se implemente una cadena que lo necesite. | Tratar el agua como un objeto sólido normal en cintas sin decidir contenedores o tuberías. |
| Cuarzo / Quartz | Condicional, etapa intermedia | Materia prima para vidrio u otras aplicaciones silíceas. | Confundirlo con sílice genérica o exigir producción de silicio para fabricar vidrio. |
| Azufre / Sulfur | Posponer hasta definir química | Reactivo con función concreta en tratamiento, productos químicos o baterías, si esas ramas entran en el juego. | Añadir ácido, recipientes y reacciones sin consumidores identificados. |
| Petróleo crudo / Crude oil | Avanzada | Familia de productos líquidos/gaseosos: combustibles preparados, lubricantes o polímeros, con decisiones reales de refinado. | Crear una refinería compleja si no existe aún transporte de fluidos ni demanda para varios productos. |
| Bauxita / Bauxite | Avanzada y condicional | Fuente de aluminio si el juego diferencia masa, resistencia, conductividad, corrosión o coste de estructuras ligeras. | Añadir una cadena larga de alúmina/aluminio sin que el material resuelva algo que el hierro no pueda. |
| Mineral de níquel / Nickel ore | Posponer hasta existir un uso exclusivo | Níquel metálico para aleaciones resistentes a calor/corrosión o una aplicación especializada. | Duplicar el rol del hierro o del aluminio sin una propiedad o receta que lo justifique. |

**Lectura de la matriz:** el núcleo firme es hierro, cobre, madera y piedra; el carbón es un recurso de expansión por descubrimiento, no por aparición tardía en el mundo. Caliza y agua pueden justificar la primera ampliación si el jugador necesita materiales de construcción o fluidos. Cuarzo, azufre, petróleo, bauxita y níquel deben entrar únicamente cuando exista una función tecnológica o industrial demostrable. Esta priorización es una recomendación de diseño dentro de R-021, no una nueva aprobación de contenido.

## 4. Cadenas industriales candidatas

Son rutas para evaluar la utilidad de cada material, no recetas aprobadas ni cantidades/tiempos definitivos. En cada cadena, los nombres de ítems que todavía no figuran en D-068, D-069 o D-070 son candidatos bilingües, no términos canónicos aprobados.

### 4.1 Hierro
**Mineral de hierro → Lingote de hierro → formas industriales → componentes mecánicos/estructurales.**

Candidatos: Placa de hierro / Iron plate; Barra de hierro / Iron rod; Perfil estructural / Structural profile; Engranaje / Gear; Bastidor / Frame. «Barra de hierro / Iron rod» sigue siendo un solo candidato, no dos formas distintas; su geometría final decidirá si «barra» o «varilla» sería más natural.

Las formas de placa y barra deben habilitar geometrías o funciones diferentes. No crear ambas si todas las recetas las aceptan indistintamente y ninguna decisión depende de su forma.

### 4.2 Cobre
**Mineral de cobre → Lingote de cobre → alambre/cable o lámina → componentes eléctricos y electrónicos.**

Candidatos: Alambre de cobre / Copper wire; Cable de cobre / Copper cable; Bobina / Coil; Circuito electrónico / Electronic circuit; Sensor / Sensor. La Placa de circuito impreso / Printed circuit board (PCB) sería un objeto diferente solo si el juego representa el soporte físico de manera independiente.

El cobre debe tener usos tempranos antes de la red eléctrica, de acuerdo con D-040: el escáner y los módulos del robot justifican esa primera demanda. No convertir automáticamente cada alambre en cable y luego en bobina si la cadena solo añade pasos.

### 4.3 Carbón y combustibles carbonosos
Carbón / Coal es el recurso natural aprobado y puede utilizarse directamente como combustible cuando el balance lo permita.

Mantener conceptos separados:
- Carbón / Coal: recurso fósil natural.
- Carbón vegetal / Charcoal: producto de carbonización de biomasa o madera, si se incorpora.
- Coque / Coke: combustible carbonoso obtenido mediante coquización, si una etapa metalúrgica avanzada lo necesita.
- Carbono / Carbon: elemento o contenido químico; no tiene por qué ser un objeto de inventario.

No introducir carbón vegetal o coque como etapas obligatorias si no ofrecen una ventaja clara: densidad energética, menor contaminación, temperatura de proceso o requisito metalúrgico.

### 4.4 Caliza, cal, cemento y concreto

Hay dos rutas diferentes que no deben confundirse:

**Ruta simplificada para materiales de construcción:** caliza y otras materias primas adecuadas → cemento → concreto. Si el juego representa el proceso industrial con mayor detalle, la ruta del cemento Portland puede incluir preparación de materias primas, formación de clínker y molienda del clínker con yeso.

- **Caliza / Limestone:** roca industrial natural; por sí sola no es cemento ni cal.
- **Clínker / Clinker:** producto intermedio obtenido al calentar una mezcla controlada de materias primas calcáreas, arcillosas y correctoras. Es opcional como objeto de inventario: puede ser una fase interna de la máquina si no aporta una decisión logística.
- **Cemento / Cement:** aglomerante fabricado al moler clínker con yeso y, según el tipo, otros materiales.
- **Concreto / Concrete:** material compuesto que utiliza cemento, agua y agregados como arena y grava o piedra triturada.
- **Cal viva / Quicklime:** producto distinto que se obtiene al calcinar caliza. Puede alimentar una cadena propia de tratamiento químico o metalúrgico.
- **Cal apagada / Hydrated lime:** producto de hidratar cal viva. Solo debe aparecer si existe una receta o función que la requiera.

**Corrección de diseño:** la cal no debe aparecer como una etapa obligatoria entre caliza y cemento. La producción de cal es una ruta independiente; el clínker es el intermediario característico de la producción de cemento Portland. Para una primera versión del juego se puede abstraer el clínker dentro de la receta del cemento, sin perder una decisión jugable.

### 4.5 Cuarzo, sílice, vidrio y silicio

Mantener separados estos conceptos:

- **Cuarzo / Quartz:** mineral natural compuesto por dióxido de silicio cristalino.
- **Sílice / Silica:** dióxido de silicio como materia prima o compuesto; puede presentarse como arena silícea, cuarzo o cuarcita. No toda sílice industrial tiene que convertirse en un objeto llamado «cuarzo».
- **Vidrio / Glass:** material fabricado a partir de materias primas silíceas y otros componentes adecuados. No requiere producir silicio metálico.
- **Silicio / Silicon:** elemento químico obtenido mediante un proceso de reducción de materiales silíceos; el silicio de alta pureza para semiconductores requiere etapas de purificación adicionales.

Una ruta de vidrio y una ruta de silicio son ramas distintas. El juego puede utilizar cuarzo o arena silícea para vidrio sin exigir que el jugador fabrique silicio. Si se incorpora electrónica avanzada, la ruta de silicio debe justificar su coste energético, sus máquinas y su progresión; no debe añadirse como paso artificial para todo circuito. Para la interfaz se recomienda mantener «Cuarzo / Quartz» para el recurso natural y «Silicio / Silicon» para el material elemental procesado. La sílice puede quedar como término de proceso o producto separado solo si una receta la necesita.

### 4.6 Azufre y química industrial
Azufre / Sulfur puede alimentar productos químicos, por ejemplo ácido sulfúrico / Sulfuric acid, si el juego incorpora baterías, tratamiento de minerales u otros procesos que lo necesiten. No introducir reactivos o recipientes solo para alargar una cadena.

### 4.7 Petróleo e hidrocarburos

**Petróleo crudo / Crude oil** es el nombre recomendado para el recurso fluido natural. «Hidrocarburos / Hydrocarbons» describe una familia de compuestos, no un producto único de inventario.

El refinado puede producir combustibles, gases, lubricantes y materias primas para polímeros. La cadena debe justificar la infraestructura de extracción, bombeo, almacenamiento y transporte de fluidos, así como sus efectos ambientales.

Candidatos: **Combustible refinado / Refined fuel**, **Lubricante / Lubricant**, **Gas combustible / Fuel gas** y **Plástico / Plastic**. «Polímero / Polymer» puede mantenerse como categoría o material técnico cuando la receta lo necesite; no crear a la vez Polímero y Plástico si representan el mismo producto y no tienen funciones diferentes.

No fijar todavía fracciones, recetas, cantidades, tiempos ni un árbol petroquímico completo.

### 4.8 Bauxita, alúmina y aluminio

**Bauxita / Bauxite → alúmina / Alumina → aluminio / Aluminum** es una secuencia conceptualmente correcta y útil como cadena avanzada.

- **Bauxita:** recurso mineral natural del que se produce alúmina; no es aluminio metálico.
- **Alúmina:** óxido de aluminio obtenido habitualmente mediante el proceso Bayer. Puede representarse como producto intermedio si el refinado aporta una decisión industrial.
- **Aluminio:** metal producido posteriormente a partir de alúmina mediante electrólisis. Su utilidad en el juego debe distinguirlo del hierro: menor masa, estructuras ligeras, carcasas o aplicaciones eléctricas si esas propiedades tienen consecuencias jugables.

No es necesario simular todas las etapas químicas reales, pero sí conservar la distinción entre bauxita, alúmina y aluminio.

### 4.9 Níquel y aleaciones especiales

Si el jugador extrae el recurso natural, el nombre provisional más claro es **Mineral de níquel / Nickel ore**; «Níquel / Nickel» debe reservarse para el metal procesado o para una etiqueta técnica que no confunda mena y elemento.

El níquel solo merece incorporarse si habilita una diferencia reconocible: aleaciones resistentes a corrosión o altas temperaturas, piezas especializadas o una familia de baterías. Si el juego no modela ninguna de esas funciones, puede posponerse o excluirse. El uso del níquel en aceros inoxidables y superaleaciones es una razón industrial real para considerarlo, pero no obliga a incluirlo en 1.0.0.

### 4.10 Convenciones recomendadas para formas y componentes

Estas convenciones refinan los nombres candidatos de R-021; no aprueban objetos ni recetas:

| Concepto | Español recomendado | English recomendado | Criterio de uso |
|---|---|---|---|
| Pieza metálica plana | Placa de hierro / Placa de cobre | Iron plate / Copper plate | Mantener «placa» si es una pieza plana y relativamente rígida; no confundir con una lámina muy delgada. |
| Pieza metálica alargada | Barra de hierro (provisional) | Iron rod | Nombre de candidato utilizado en el glosario industrial; ajustar a «varilla» si el modelo resulta fino/cilíndrico. No crear ambos objetos sin una función distinta. |
| Conductor metálico simple | Alambre de cobre | Copper wire | Conductor individual, normalmente sin la protección/aislamiento que caracterizaría un cable terminado. |
| Conductor preparado | Cable de cobre | Copper cable | Usarlo como objeto separado solo si incorpora aislamiento, cubierta, varios conductores o una función de instalación que el alambre no cumple. |
| Componente inductivo | Bobina | Coil | La bobina es un devanado de conductor; nombrarla «de cobre» solo si la composición importa al jugador. |
| Componente electrónico funcional | Circuito electrónico | Electronic circuit | Conjunto funcional abstracto; no presupone que el jugador fabrique una placa física por separado. |
| Soporte físico de electrónica | Placa de circuito impreso | Printed circuit board (PCB) | Concepto distinto del circuito electrónico; incorporarlo solo si la placa se manipula como producto independiente. |
| Pieza dentada de transmisión | Engranaje | Gear | No fijar hierro o acero en el nombre hasta que el material sea una propiedad relevante de la receta o del desempeño. |
| Estructura lineal de soporte | Perfil estructural | Structural profile | Preferible como familia genérica; «viga» describe una forma/uso concreto y no debe ser sinónimo universal de perfil. |

**Recomendaciones de simplificación:**

- No introducir a la vez barra y varilla, alambre y cable, circuito y placa de circuito impreso si no existe una diferencia visible, logística o de receta.
- Un motor suele ser un conjunto electromecánico integrado, no una pieza simple. Un sensor puede ser un dispositivo o subconjunto funcional. Clasificarlos según lo que el jugador fabrica y utiliza, no solo por el nombre.
- «Módulo de control» y «unidad de energía» son demasiado genéricos para fijarlos como objetos. Antes se debe definir si representan una placa, un dispositivo electrónico, una fuente de alimentación, un sistema de distribución o un módulo del robot.
- Evitar los nombres con material añadido («engranaje de hierro», «bobina de cobre») salvo que existan variantes de material con propiedades o recetas diferentes.

## 5. Reglas de diseño del catálogo

**Aplicación de D-072 — calidad antes que cantidad:** la meta no es maximizar el número de recursos, objetos o pasos de fabricación. Es preferible un conjunto reducido de cadenas que los jugadores entiendan, utilicen y recuerden, con una función claramente diferenciada para cada material. Un candidato que no supere los criterios de función, diferenciación, integración, identidad visual, localización, rendimiento y prueba debe simplificarse, fusionarse, posponerse o descartarse.

1. **Uso antes que realismo:** cada material debe habilitar una receta, construcción, mejora, combustible o sistema con una razón comprensible.
2. **Una identidad jugable por objeto:** dos nombres distintos solo justifican dos ítems si cambian la forma, propiedad, función, logística, receta o progresión.
3. **Cada etapa debe aportar algo:** trituración, beneficio, refinado o fabricación deben crear una elección, mejorar el rendimiento, separar un material útil, habilitar una tecnología o cambiar el comportamiento del producto.
4. **No obligar a todas las cadenas a ser iguales:** hierro puede tener una ruta de fundición directa; cobre puede incorporar beneficio/refinado si la progresión lo necesita; petróleo requiere procesos de fluidos; agua puede entrar directamente como fluido.
5. **Separar fuente y producto:** un yacimiento, veta, manto, árbol o cuerpo de agua del mundo no es lo mismo que el objeto, material o fluido que el jugador obtiene.
6. **Mantener independientes familia, estado y logística:** sólido, líquido, gas y energía son atributos de materia o sistema. No convertir un líquido en objeto sólido apilable sin justificar un recipiente o embalaje.
7. **Subproductos como ramas, no como peajes:** ganga, estéril, relaves, escoria y chatarra no se deben añadir automáticamente. Representarlos solo si influyen en almacenamiento, contaminación, recuperación, reciclaje o decisiones de proceso.
8. **Identidad bilingüe estable:** cada concepto tiene una clave técnica estable y nombres es-419/en; nunca usar la traducción como ID.
9. **No añadir traducciones prematuras al CSV:** incorporar claves cuando exista la interfaz, receta o inventario y probar ambos idiomas.
10. **Evitar recetas de relleno:** no exigir una pieza intermedia solo para aumentar el número de pasos.
11. **Revisar el coste sistémico:** cada recurso nuevo afecta generación geológica, prospección, extracción, transporte, almacenamiento, fluidos, recetas, UI, traducciones, balance, guardado y rendimiento.
12. **Diseñar desde las necesidades finales:** partir de una máquina, módulo o construcción que el jugador necesita y retroceder por sus ingredientes, evitando introducir componentes sin consumidores reales.

## 6. Ficha obligatoria para evaluar un material nuevo

Antes de aprobarlo, documentar: nombre canónico español/inglés; entidad natural de origen; tipo y estado de materia; forma del mundo y objeto obtenido; método de extracción; máquinas compatibles; proceso y entradas/salidas; función concreta y consumidores; etapa de progresión; alternativas; almacenamiento/transporte; subproductos o residuos; identidad visual; e impacto en generación, balance y rendimiento. Añadir además qué decisión jugable aporta y por qué no basta una alternativa más sencilla.

## 7. Prueba de consistencia con el primer ciclo industrial

La taxonomía y los materiales candidatos deben respetar el ciclo inicial ya establecido por las decisiones del proyecto. Este apartado es una comprobación de dependencias, no una receta aprobada.

| Sistema | Restricción de diseño ya establecida | Consecuencia para R-021 |
|---|---|---|
| Extracción manual inicial | El Módulo de minería puede extraer Mineral de hierro, Mineral de cobre, Carbón y Roca común; el Módulo de tala obtiene Madera (D-032 y D-039). | Los nombres aprobados de recursos y productos deben mantenerse. No inventar una nueva herramienta o recurso intermedio para estas acciones básicas. |
| Primer combustible | La Madera está disponible al inicio y puede alimentar directamente el Horno de piedra (D-033 y D-034). | La primera fundición no puede exigir carbón, electricidad, coque ni un combustible preparado. |
| Primer procesamiento | El primer horno convierte mineral metálico en lingotes (D-027), con madera como combustible inicial. | No añadir trituración, concentración o refinado previo de hierro/cobre como requisito sin una ventaja jugable aprobada. |
| Primera perforadora | La perforadora minera de combustión utiliza combustible inicial, perfora verticalmente y trabaja sin conexión logística obligatoria; también excava Roca común y guarda Piedra y menas en su buffer (D-043 a D-045). | Su receta debe evitar ciclos: no puede requerir un producto que solo ella misma produce. La composición exacta sigue pendiente; R-021 no añade materiales ni componentes a esa receta. |
| Cobre y electrónica temprana | El cobre debe dar lugar a sensores y componentes electrónicos para módulos del robot antes de la red eléctrica (D-040 y D-047). | Mantener la rama electrónica como uso temprano con identidad propia. No exigir una red eléctrica para que exista electrónica básica. |
| Carbón | El carbón existe desde la generación; el jugador puede encontrarlo mediante exploración y el módulo inicial puede extraerlo si lo alcanza (D-033, D-038 y D-039). | «Primera expansión» describe el ritmo de descubrimiento, no un bloqueo tecnológico. No hacer aparecer depósitos al desbloquear una receta. |
| Logística inicial | Las cintas básicas no consumen electricidad ni combustible (D-048); los insertadores de combustión tienen alimentación separada (D-049). | No tratar la cinta como una máquina eléctrica ni mezclar combustible de insertador con el flujo normal de objetos. La integración de la primera cadena logística se mantiene pendiente donde corresponda. |

### Orden recomendado de dependencias, sin fijar recetas

1. Recolección manual de Madera, Piedra y minerales accesibles.
2. Construcción/obtención de un Horno de piedra que no dependa de lingotes todavía inexistentes.
3. Fundición inicial directa con Madera para obtener Lingote de hierro y Lingote de cobre.
4. Fabricación manual de los componentes estrictamente necesarios para construir la primera perforadora, sin estación física obligatoria para las recetas básicas (D-035).
5. Puesta en marcha de la perforadora con combustible disponible al inicio; extracción vertical de Roca común y mineral y recogida manual del buffer.
6. Desarrollo paralelo del uso electrónico del cobre para el sensor de prospección y módulos del robot.
7. Expansión logística y de combustibles en el momento que resulte útil; no convertir la cinta o el insertador en prerequisitos para comprobar que la perforadora automatiza la extracción.

**Recomendación de progresión:** salvo que una decisión posterior justifique lo contrario, el sensor de prospección y sus componentes electrónicos deberían ser una rama temprana paralela a la construcción de la primera perforadora, no un requisito circular para fabricar o activar esa misma máquina. Los indicios geológicos visibles siguen teniendo valor desde el principio (D-047). La señal del sensor debe conservar el grado de incertidumbre aprobado: zona/dirección probable e intensidad aproximada, no confirmación ni lectura de reservas.

## 8. Referencias y alcance

- GDD 7.7 y D-027: el procesamiento comienza con procesos fáciles de entender; una etapa adicional debe aportar decisión, función o resultado útil.
- D-036 y D-040: hierro y cobre son los metales principales; el cobre tiene uso temprano en sensores y electrónica antes de la red eléctrica.
- D-037: catálogo equilibrado y progresivo; los candidatos no son todos obligatorios para 1.0.0.
- D-070 y D-071: nombres iniciales y convención geológica aprobados; R-021 no puede reabrirlos sin una razón y una revisión explícita.
- Servicio Geológico Mexicano (SGM), **Beneficio y transformación de minerales**: distingue operaciones de preparación y concentración (lavado, trituración, molienda, clasificación y separación de mena/ganga) de los procesos de transformación metalúrgica: https://www.sgm.gob.mx/Web/MuseoVirtual/Aplicaciones_geologicas/Beneficio-y-transformacion--minerales.html
- SGM, **Yacimientos minerales**: define mena, ganga, cuerpo mineralizado, reservas, recursos y estéril; útil para mantener separadas esas entidades: https://www.sgm.gob.mx/Web/MuseoVirtual/Aplicaciones_geologicas/Yacimientos-minerales.html
- U.S. Geological Survey (USGS), **Copper Statistics and Information**: describe la ruta habitual de concentración de minerales sulfurados de cobre, fundición y refinación electrolítica, y sus principales usos eléctricos: https://www.usgs.gov/centers/national-minerals-information-center/copper-statistics-and-information/
- USGS, **Cement Statistics and Information** y **Bauxite and Alumina Statistics and Information**: respaldan la distinción clínker/cemento y bauxita/alúmina: https://www.usgs.gov/centers/national-minerals-information-center/cement-statistics-and-information ; https://www.usgs.gov/centers/national-minerals-information-center/bauxite-and-alumina-statistics-and-information
- American Cement Association, **How Cement Is Made** y **Cement & Concrete FAQ**: explica el clínker, su molienda con yeso y la composición del concreto con agua y agregados: https://www.cement.org/cement-concrete/how-cement-is-made/ ; https://www.cement.org/cement-concrete/cement-concrete-faq/
- USGS, **Silica Statistics and Information** y **Silicon Statistics and Information**: distinguen sílice de silicio metálico y sus diferentes aplicaciones: https://www.usgs.gov/centers/national-minerals-information-center/silica-statistics-and-information ; https://www.usgs.gov/centers/national-minerals-information-center/silicon-statistics-and-information
- USGS, **Nickel Statistics and Information**: usos del níquel en acero inoxidable, superaleaciones, baterías y otras aplicaciones: https://www.usgs.gov/centers/national-minerals-information-center/nickel-statistics-and-information
- Satisfactory Wiki, **Tutorial: Production line**: referencia práctica de tasas, división de ingredientes, buffers y cuellos de botella; es un referente de legibilidad y planificación, no una receta que deba copiarse: https://satisfactory.wiki.gg/wiki/Tutorial:Production_line
- Factorio: referencia de claridad para rutas extracción → procesamiento → fabricación, no una fuente que determine el contenido de Deepstar Foundry: https://www.factorio.com/game/content

## 9. Estado y resultado de la evaluación preliminar

R-021 ha recibido una **evaluación técnica preliminar**, pero sigue pendiente de aprobación del propietario. La evaluación y cualquier propuesta posterior deberán respetar D-072: no se añadirán materiales o componentes para aumentar el tamaño del catálogo; cada uno debe mejorar de manera reconocible el juego y sostener el estándar de calidad previsto. La recomendación es conservar su enfoque general y refinarlo con estas reglas:

- Usar las siete familias funcionales de la sección 2, sin convertirlas en una escalera obligatoria.
- Tratar los estados físicos, los tipos de transporte y la energía como atributos transversales.
- Mantener preparación/beneficio como ruta opcional y no convertir operaciones intermedias en ítems si no crean una decisión.
- Corregir la cadena de cemento: la cal no es un paso obligatorio entre caliza y cemento; el clínker es el intermediario propio del cemento Portland y puede quedar abstraído dentro de una máquina.
- Mantener separados circuito electrónico y placa de circuito impreso; alambre y cable; barra y varilla; mineral de níquel y níquel procesado.
- Tratar subproductos y residuos como salidas laterales que solo se vuelven objetos cuando tengan una función real.

Esta evaluación **no aprueba** materiales nuevos, recursos, máquinas, recetas, cantidades, tiempos, tecnologías, ni el contenido del catálogo para la versión 1.0.0. No modifica D-037, D-045, D-070 ni D-071.
