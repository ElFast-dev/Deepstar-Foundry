# Catálogo de recursos y materiales — Deepstar Foundry

> Estado: documento de trabajo para R-021; propuesta, no catálogo definitivo.
> GDD de referencia: 1.65.0. Decisiones base: D-036, D-037, D-045, D-070 y D-071.
> Idiomas: español latinoamericano (es-419) e inglés (en).

## 1. Propósito

Organizar recursos, materiales procesados, componentes y sistemas industriales para evitar nombres inconsistentes y cadenas artificialmente largas. Este documento no aprueba recursos nuevos, recetas, cantidades, tiempos, máquinas ni tecnologías.

**Cada material debe tener una función concreta en el juego.** No se incorpora un objeto solo porque exista en la industria real o porque otro juego lo utilice.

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
| Intermedia | Cuarzo | Quartz | Fuente mineral para vidrio/sílice y, si se justifica, química de silicio. |
| Intermedia | Azufre | Sulfur | Insumo de química industrial si existen procesos que lo necesiten. |
| Avanzada | Hidrocarburos / petróleo | Hydrocarbons / crude oil | Combustibles procesados, lubricantes y polímeros. |
| Avanzada | Bauxita | Bauxite | Fuente mineral para producir alúmina y aluminio. |
| Avanzada | Níquel | Nickel | Aleaciones o componentes especializados, si existe una necesidad concreta. |

No confundir que un recurso exista geológicamente con que el jugador pueda extraerlo, procesarlo o conocerlo desde el comienzo. D-038 establece que los recursos incluidos existen desde la generación; la progresión desbloquea conocimiento, acceso, extracción, procesamiento y transporte.

## 4. Cadenas industriales candidatas

Son rutas para evaluar la utilidad de cada material, no recetas aprobadas ni cantidades/tiempos definitivos.

### 4.1 Hierro
**Mineral de hierro → Lingote de hierro → formas industriales → componentes mecánicos/estructurales.**

Candidatos: Placa de hierro / Iron plate; Barra de hierro / Iron rod; Perfil de hierro / Iron beam; Engranaje / Gear; Bastidor / Frame.

Las formas de placa y barra deben habilitar geometrías o funciones diferentes. No crear ambas si todas las recetas las aceptan indistintamente y ninguna decisión depende de su forma.

### 4.2 Cobre
**Mineral de cobre → Lingote de cobre → alambre/cable o lámina → componentes eléctricos y electrónicos.**

Candidatos: Alambre de cobre / Copper wire; Cable de cobre / Copper cable; Bobina de cobre / Copper coil; Circuito / Circuit board; Sensor / Sensor.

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
**Caliza / Limestone → cal / Lime → cemento / Cement → concreto / Concrete** es una cadena posible, no una obligación.

- Caliza: roca/mineral industrial extraído.
- Cal: producto de calcinación de caliza.
- Cemento: aglomerante hidráulico fabricado mediante procesos y materias primas específicos.
- Concreto: material compuesto que utiliza cemento, agua y agregados.

Si el juego necesita construir estructuras de concreto, puede tener sentido introducir cemento y concreto. La cal solo debe existir como etapa independiente si se usa en otro proceso o aporta una decisión relevante.

### 4.5 Cuarzo, sílice, vidrio y silicio
Mantener separados:
- Cuarzo / Quartz: mineral natural.
- Sílice / Silica: dióxido de silicio como material o compuesto.
- Vidrio / Glass: material fabricado a partir de materias primas apropiadas.
- Silicio / Silicon: elemento refinado de alta pureza, si se incorpora a electrónica avanzada.

No usar «cuarzo», «sílice» y «silicio» como nombres intercambiables. El vidrio puede ser una ruta industrial útil sin obligar a fabricar silicio; la ruta electrónica de silicio requiere justificar procesos de pureza y tecnología.

### 4.6 Azufre y química industrial
Azufre / Sulfur puede alimentar productos químicos, por ejemplo ácido sulfúrico / Sulfuric acid, si el juego incorpora baterías, tratamiento de minerales u otros procesos que lo necesiten. No introducir reactivos o recipientes solo para alargar una cadena.

### 4.7 Petróleo e hidrocarburos
Petróleo crudo / Crude oil es un fluido natural, no una placa o bloque de inventario convencional. El refinado puede producir combustibles, lubricantes y materias primas para polímeros.

Candidatos: Combustible refinado / Refined fuel; Lubricante / Lubricant; Polímero / Polymer; Plástico / Plastic, si se diferencia funcionalmente del polímero base.

La cadena debe justificar instalaciones, transporte de fluidos, almacenamiento y efectos ambientales. No fijar todavía fracciones ni recetas.

### 4.8 Bauxita, alúmina y aluminio
**Bauxita / Bauxite → alúmina / Alumina → aluminio / Aluminum.**

Bauxita es la materia prima mineral; alúmina es el producto refinado intermedio; aluminio es el metal obtenido posteriormente. No llamar «aluminio» a la bauxita. El aluminio puede justificar estructuras ligeras o carcasas si el peso importa en construcción, vehículos, energía o costes.

### 4.9 Níquel y aleaciones especiales
Níquel / Nickel debe incorporarse únicamente si habilita una familia útil: aleaciones resistentes, piezas sometidas a calor/corrosión o componentes especializados. Si el juego no modela esas propiedades ni las necesita en recetas, puede posponerse o excluirse.

## 5. Reglas de diseño del catálogo

1. **Uso antes que realismo:** cada material debe aparecer en una receta, construcción, mejora, combustible o sistema con una razón comprensible.
2. **No duplicar funciones:** si dos objetos sirven para lo mismo y no existe una decisión significativa, fusionar o eliminar uno.
3. **Cada etapa debe aportar algo:** beneficio, refinado o fabricación debe crear una propiedad, elección, mejora de eficiencia o puerta de progresión.
4. **No obligar a todas las cadenas a ser iguales:** el hierro puede fundirse directamente; el petróleo puede necesitar refinado; el agua puede entrar como fluido.
5. **Separar mundo e inventario:** bloque voxel, recurso extraído, fluido, material procesado y componente son entidades distintas.
6. **Mantener tipos de materia coherentes:** sólido, fluido, gas y energía no deben tratarse como el mismo tipo de objeto logístico.
7. **Identidad bilingüe estable:** cada concepto tiene una clave técnica estable y nombres es-419/en; nunca usar la traducción como ID.
8. **No añadir traducciones prematuras al CSV:** incorporar claves cuando exista la interfaz, receta o inventario y probar ambos idiomas.
9. **Evitar recetas de relleno:** no exigir una pieza intermedia solo para aumentar el número de pasos.
10. **Revisar el coste sistémico:** cada recurso nuevo afecta generación geológica, prospección, minería, almacenamiento, cintas de dos carriles, recetas, UI, traducciones, balance y rendimiento.

## 6. Ficha obligatoria para evaluar un material nuevo

Antes de aprobarlo, documentar: nombre canónico español/inglés; tipo de materia; forma en el mundo; método de extracción; máquinas compatibles; procesos y productos; usos concretos; momento de descubrimiento/extracción/procesamiento; alternativas; almacenamiento/transporte; identidad visual; y razón por la que merece existir frente a una alternativa más sencilla.

## 7. Referencias y alcance

- GDD 7.7 y D-027: el procesamiento comienza con procesos fáciles de entender; una etapa adicional debe aportar decisión, función o resultado útil.
- D-036 y D-040: hierro y cobre son los metales principales; el cobre tiene uso temprano en sensores y electrónica antes de la red eléctrica.
- D-037: catálogo equilibrado y progresivo; los candidatos no son todos obligatorios para 1.0.0.
- D-070: nombres iniciales aprobados.
- D-071: convención geológica, prospección y contador de contenido restante.
- Factorio: referencia de claridad de progresión extracción → fundición → fabricación.
- Satisfactory: referencia de cadenas y lectura de tasas/ciclos, por ejemplo minero → fundición → constructor.
- European Commission JRC RMIS: el beneficio mineral puede separar minerales valiosos de ganga y producir concentrado y relaves; es una explicación técnica, no una obligación de añadir esas etapas al juego.

Fuentes:
- https://www.factorio.com/game/content
- https://satisfactory.wiki.gg/wiki/Tutorial:Production_line
- https://rmis.jrc.ec.europa.eu/uploads/H-I-L-M_Glossary_2020_09_08.pdf

## 8. Estado

R-021 sigue pendiente de evaluación y aprobación del propietario. Este documento organiza la investigación y los candidatos; no modifica D-037 ni convierte las cadenas de ejemplo en contenido confirmado.
