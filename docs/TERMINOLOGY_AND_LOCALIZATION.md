# Nomenclatura y localización — Deepstar Foundry

> **Estado:** requisito bilingüe confirmado; catorce nombres iniciales de módulos, máquinas, logística y recursos aprobados por D-068, D-069 y D-070; D-071 aprueba la terminología geológica y de prospección. R-021 organiza los materiales industriales y componentes; recibió una evaluación técnica preliminar, pero sigue pendiente de aprobación. No añade nombres canónicos ni recetas. El CSV conserva 118 claves y sus IDs técnicos.
> **Idiomas iniciales:** español latinoamericano y English.
> **Locales recomendados:** `es-419` y `en`.
> **Motor:** Godot 4.7.2-stable.
> **Decisiones relacionadas:** D-066, D-067, D-068, D-069, D-070 y D-071; dirección del proyecto y vocabulario actual en `docs/GDD.md`, `docs/DECISIONS.md` y `docs/LOGISTICS_ARCHITECTURE.md`.

## 1. Objetivo

Cada concepto del juego debe tener un nombre canónico en español latinoamericano y su equivalente funcional en inglés. No se debe elegir una palabra distinta cada vez que aparece un objeto en el GDD, una pantalla, una receta, una descripción, un tutorial o un mensaje de error.

La localización no será una traducción literal palabra por palabra. Las dos versiones deben comunicar la misma función, identidad y nivel tecnológico con términos naturales para sus respectivos idiomas.

Este documento es la fuente central de términos. Cuando se apruebe un término, se actualizarán aquí primero las equivalencias y después los documentos, las fichas de datos y la interfaz que lo utilicen.

## 2. Idiomas y códigos

### Español latinoamericano

- Nombre mostrado al jugador: **Español (Latinoamérica)**.
- Identificador de locale recomendado: `es-419`.
- Se utilizará español latinoamericano neutral, sin modismos específicos de un solo país.
- Evitar formas propias del español peninsular cuando haya una alternativa habitual y natural en Latinoamérica.
- Los nombres deben ser claros para jugadores de distintos países latinoamericanos; no depender de jerga técnica que no ayude a entender la función.

### English

- Nombre mostrado al jugador: **English**.
- Identificador recomendado: `en` (inglés general, no limitado de entrada a Estados Unidos o Reino Unido).
- Usar inglés internacional claro y consistente.
- Evitar regionalismos innecesarios y expresiones que solo se entiendan en una región.

Unicode CLDR reconoce `es-419` como Spanish (Latin America). Deepstar guarda la preferencia semántica `es-419` y muestra «Español (Latinoamérica)». En Godot 4.7.2, la lista de locales admitidos incluye `es` y `en`, pero no enumera `es-419`; por eso, esta primera implementación usa `es` como locale interno del motor para los textos españoles, conservando `es-419` en la configuración propia del juego. El CSV usa columnas `keys,es,en`, y el proyecto registra los recursos importados `game.es.translation` y `game.en.translation`. Esta decisión técnica no convierte el idioma del juego en español peninsular: el contenido de la columna `es` está redactado en español latinoamericano neutral.

## 3. Reglas de nomenclatura

1. **Un concepto, un término canónico.** No alternar sin motivo entre sinónimos como taladro, perforadora, taladro minero y perforadora minera para la misma máquina.
2. **Distinguir objeto, función y proceso.** El módulo del robot que transforma una mano no es la misma entidad que la perforadora industrial colocada en el terreno. La fundición es un proceso; el horno es la máquina.
3. **Nombrar por función y después por tecnología.** Cuando una familia tenga versiones distintas, mantener la misma raíz y especificar su fuente de energía o capacidad: perforadora minera de combustión / perforadora minera eléctrica.
4. **Preferir nombres comprensibles en la interfaz.** Los términos técnicos internos pueden ser más cortos que los nombres mostrados al jugador. Por ejemplo, el código puede usar `output_buffer`, mientras la UI dice «Almacenamiento de salida».
5. **No usar el color como único diferenciador.** Los nombres de máquinas y recursos deben permitir reconocerlos y distinguirlos sin depender del color.
6. **No inventar abreviaturas para ahorrar espacio.** Primero se ajusta el diseño de la interfaz; solo se acortan nombres cuando exista una razón real y el concepto siga claro.
7. **Evitar títulos de tecnología inconsistentes.** No mezclar sin un patrón «básico», «Mk I», «de combustión», «primitivo» y «manual» como si significaran el mismo nivel.
8. **Mantener gramática natural en cada idioma.** Se permite que el orden de palabras cambie entre español e inglés para conservar claridad y naturalidad.
9. **Distinguir los nombres del mundo y los del inventario.** Una roca del terreno, un bloque de mineral y el objeto extraído pueden necesitar nombres distintos.
10. **Los nombres propios del universo se mantienen como nombres propios**, salvo que se apruebe una traducción narrativa específica. «Madre» puede tener equivalente «Mother» como nombre/título de personaje, pero debe mantenerse uniforme en todo el lore.

## 4. Glosario bilingüe inicial

Los siguientes ocho términos están **aprobados por D-068 y D-069**. Deben utilizarse de forma uniforme en contenido nuevo, documentación, fichas de máquina y futuras interfaces.

### 4.1 Nombres canónicos aprobados

| Concepto | Español latinoamericano | English | Regla de uso |
|---|---|---|---|
| Capacidad modular del robot para minar | **Módulo de minería** | **Mining module** | Módulo corporal. «Taladro compacto» describe la herramienta física que despliega; no es el nombre del módulo. |
| Primera máquina minera industrial | **Perforadora minera de combustión** | **Combustion mining drill** | Máquina fija de extracción vertical. Distinguirla del módulo del robot. |
| Primera máquina de fundición | **Horno de piedra** | **Stone furnace** | Nombre del aparato. «Fundición / Smelting» identifica el proceso. |
| Transporte de objetos | **Cinta transportadora** | **Conveyor belt** | Nombre de la familia de transporte. «Cinta» puede usarse como forma corta cuando el contexto sea claro. |
| Máquina de transferencia entre puntos | **Insertador** | **Inserter** | Nombre de la máquina completa. «Brazo articulado» describe su mecanismo físico, no una categoría alternativa. |
| Dispositivo de división y combinación de flujos | **Divisor de cintas** | **Conveyor splitter** | Nombre completo de la máquina. Sus reglas de filtrado, prioridad y balanceo se rigen por la arquitectura logística y sus decisiones funcionales. |
| Una de las dos vías de la cinta | **Carril** | **Lane** | Cada cinta tiene dos carriles longitudinales independientes (D-050). |
| Variante de insertador que quema combustible | **Insertador a combustión** | **Burner inserter** | Variante tecnológica del Insertador. No usar «insertador de combustión» en contenido nuevo. |

La aprobación de un nombre no aprueba automáticamente recetas, dimensiones, velocidades, geometría de puertos, reglas de conexión ni otras mecánicas que sigan pendientes en sus respectivos documentos.

### 4.2 Candidatos recomendados, todavía no aprobados

Los términos no marcados como aprobados son propuestas para mantener una dirección coherente. No deben presentarse como nombres definitivos hasta que el propietario los confirme.

| Concepto | Español latinoamericano propuesto | English propuesto | Observaciones |
|---|---|---|---|
| Módulo corporal para cortar árboles | Módulo de tala | Woodcutting module | Nombre claro y paralelo a Módulo de minería. Pendiente de aprobación. |
| Versión eléctrica futura de la perforadora | Perforadora minera eléctrica | Electric mining drill | Mantiene la raíz de la familia y cambia la tecnología. |
| Proceso de convertir minerales metálicos en metal | Fundición | Smelting | Nombre del proceso, no de la máquina. |
| Categoría general de máquina que realiza fundición | Horno de fundición | Smelter | El nombre de cada horno concreto dependerá de su familia y método. |
| Recurso de inventario obtenido de bloques de hierro | **Mineral de hierro** | **Iron ore** | **Aprobado por D-070.** Usar este término en la interfaz; reservar «mena» para documentación geológica cuando aporte precisión. |
| Recurso de inventario obtenido de bloques de cobre | **Mineral de cobre** | **Copper ore** | **Aprobado por D-070.** Mantener el paralelismo con Mineral de hierro. |
| Recurso geológico y combustible | **Carbón** | **Coal** | **Aprobado por D-070.** Recurso fósil combustible; no usar «Mineral de carbón / Coal ore». La etiqueta visible de la celda actual se ha corregido manteniendo el ID técnico. |
| Bloque voxel mineralizado de hierro | Bloque de mineral de hierro | Iron ore block | Nombre del bloque del mundo. El objeto extraído se llama Mineral de hierro / Iron ore. |
| Bloque voxel mineralizado de cobre | Bloque de mineral de cobre | Copper ore block | Nombre del bloque del mundo. El objeto extraído se llama Mineral de cobre / Copper ore. |
| Bloque voxel mineralizado de carbón | Bloque de carbón | Coal block | Nombre provisional del bloque del mundo; el objeto extraído es Carbón / Coal. La forma geológica del depósito no tiene por qué ser un bloque cúbico. |
| Cuerpo geológico con concentración aprovechable de recursos | Yacimiento mineral (nombre visible recomendado) | Mineral deposit | Término general recomendado para el cuerpo 3D que contiene bloques mineralizados y roca encajante. «Depósito mineral» o «depósito de minerales» se conserva como sinónimo técnico e histórico; no usar ambos como nombres alternativos en la interfaz. |
| Formación alargada asociada a fracturas de la roca | Veta mineral / Veta de hierro / Veta de cobre | Mineral vein / Iron vein / Copper vein | Reservar «veta» para esta morfología concreta. No llamar veta a todo yacimiento 3D ramificado o masivo. |
| Formación tabular de carbón entre estratos | Manto de carbón | Coal seam / Coal bed | Reservar «manto» para la capa tabular; no usar «veta de carbón» como nombre general de esta geometría. |
| Material rocoso no mineralizado del terreno | **Roca común** | **Common rock** | **Aprobado por D-070.** Nombre del bloque del mundo; su extracción produce Piedra / Stone según D-045. |
| Objeto de inventario obtenido al extraer roca común | **Piedra** | **Stone** | **Aprobado por D-070.** Producto de minería; no confundir con el bloque Roca común / Common rock. La clave de inventario se añadirá cuando exista esa interfaz. |
| Metal procesado de hierro | Lingote de hierro | Iron ingot | Producto de fundición. |
| Metal procesado de cobre | Lingote de cobre | Copper ingot | Producto de fundición. |
| Recurso vegetal que puede servir como combustible | **Madera** | **Wood** | **Aprobado por D-070.** Reservar «Tronco de madera / Log» para un objeto que represente un tronco completo, si el juego lo incorpora. |
| Pieza modular de una ruta de cinta | Segmento de cinta | Belt segment | Distinguir la pieza construible de la ruta logística completa. |
| Inventario lógico de productos de una máquina | Almacenamiento de salida | Output storage | En documentación técnica puede llamarse «buffer de salida»; en la interfaz usar el nombre claro para el jugador. |
| Fuente que alimenta máquinas eléctricas | Red eléctrica | Power grid | No confundir con la red logística o de cintas. |
| Conjunto conectado de transporte | Red logística | Logistics network | Puede incluir cintas, insertadores, divisores, puertos y almacenes compatibles. |
| Magnitud de suministro o consumo instantáneo | Potencia | Power | Se expresa en W, kW o MW. No confundir con energía acumulada. |
| Cantidad de trabajo o combustible disponible | Energía | Energy | Se expresa en J o MJ. |
| Impacto ambiental generado por una máquina | Contaminación | Pollution | Reservar «Emisiones / Emissions» para describir la tasa o los gases emitidos si el sistema los distingue. |
| Objeto transportable en una cinta o inventario | Objeto | Item | En la interfaz preferir «objeto», «producto» o «unidad» según el contexto; reservar «item» para datos y documentación técnica inglesa. |

### 4.3 Modelo de nombres para geología, bloques y objetos

Esta sección establece la separación terminológica para que el mundo voxel, la geología y la logística no utilicen la misma palabra para entidades distintas. **D-070 aprueba los seis nombres de recursos y D-071 aprueba la convención geológica/prospección.** La nomenclatura visible nueva debe seguir esos términos; D-046/D-047 y las etiquetas históricas no se reescriben.

| Capa del juego | Concepto | Español recomendado | English recomendado | Qué identifica |
|---|---|---|---|---|
| Geología | Cuerpo subterráneo general | Yacimiento mineral (nombre visible recomendado) | Mineral deposit | Formación 3D completa que contiene recursos; puede ser ramificada, masiva, irregular o estar parcialmente enterrada. «Depósito mineral» permanece como sinónimo técnico/histórico. |
| Geología | Formación alargada asociada a fractura | **Veta** | **Vein** | Morfología concreta; no es sinónimo de cualquier yacimiento. Aprobado por D-071. |
| Geología | Formación tabular de carbón | **Manto de carbón** | **Coal seam** | Capa de carbón entre estratos. Aprobado por D-071. |
| Geología | Parte visible en superficie | **Afloramiento** | **Outcrop** | Porción expuesta que puede dar pistas sobre lo que continúa bajo tierra. Aprobado por D-071. |
| Prospección | Pista visible del terreno | **Indicio geológico** | **Geological clue** | Rasgo de la superficie que puede orientar la búsqueda, sin confirmar un yacimiento. Aprobado por D-071. |
| Prospección | Señal indirecta del escáner | **Anomalía de prospección** | **Prospecting anomaly** | Señal geológica indirecta que orienta la exploración, pero no confirma por sí sola un yacimiento. Aprobado por D-071. |
| Mundo voxel | Material no mineralizado | Roca común | Common rock | Material del terreno que puede cubrir un depósito. |
| Mundo voxel | Celda mineralizada de hierro | Bloque de mineral de hierro | Iron ore block | Bloque destruible con reserva interna; no es el objeto de inventario. |
| Mundo voxel | Celda mineralizada de cobre | Bloque de mineral de cobre | Copper ore block | Igual distinción entre bloque y producto. |
| Mundo voxel | Celda natural con reserva de carbón | Carbón (si la celda representa carbón sólido) / Roca carbonífera (si representa carbón dentro de roca) | Coal / Coal-bearing rock | El nombre depende de lo que represente el modelo visual; no usar «Mineral de carbón / Coal ore». El objeto extraído es Carbón / Coal. Si se fabrica carbón comprimido, usar «Bloque compacto de carbón / Compressed coal block». |
| Inventario | Producto de hierro extraído | Mineral de hierro | Iron ore | Objeto apilable que sale del bloque y entra al inventario, cinta o buffer. |
| Inventario | Producto de cobre extraído | Mineral de cobre | Copper ore | Objeto apilable que sale del bloque y entra al inventario, cinta o buffer. |
| Inventario/combustible | Producto de carbón extraído | Carbón | Coal | Objeto apilable y combustible; no usar «Mineral de carbón». |
| Inventario | Producto de roca común | Piedra | Stone | Objeto producido al extraer roca común, conforme a D-045. |
| Inventario/combustible | Recurso vegetal inicial | Madera | Wood | Recurso obtenido mediante el módulo de tala y combustible inicial según D-033. |
| Procesamiento | Producto de hierro fundido | Lingote de hierro | Iron ingot | Material procesado; no es mineral sin procesar. |
| Procesamiento | Producto de cobre fundido | Lingote de cobre | Copper ingot | Material procesado; no es mineral sin procesar. |

**Reglas que se desprenden de este modelo:**

1. El bloque del mundo y el objeto que deja caer pueden tener nombres distintos. Si en el futuro se fabrica un bloque comprimido con carbón, debe llamarse «Bloque compacto de carbón / Compressed coal block» para no confundirlo con la celda natural del depósito. Por ejemplo, «Bloque de mineral de hierro» deja caer «Mineral de hierro».
2. D-071 aprueba «Yacimiento mineral / Mineral deposit» como nombre visible general. «Veta / Vein» identifica una morfología alargada asociada a fracturas; «Manto de carbón / Coal seam» identifica una formación tabular. D-046 conserva su redacción técnica histórica y no se modifica.
3. «Afloramiento» nombra únicamente la parte visible del depósito, no la reserva subterránea completa.
4. «Carbón / Coal» es el nombre aprobado del recurso y combustible. Si una celda voxel futura muestra una matriz de roca con inclusiones, puede describirse como «Roca carbonífera / Coal-bearing rock»; el objeto extraído continúa llamándose Carbón. Una forma fabricada y comprimida debe llamarse «Bloque compacto de carbón / Compressed coal block».
5. D-070 aprueba la distinción: «Roca común / Common rock» es el bloque del terreno; «Piedra / Stone» es el producto que se obtiene al extraerla, de acuerdo con D-045.
6. D-070 aprueba «Mineral de hierro/cobre» para los recursos metálicos sin procesar; «Lingote de hierro/cobre» identifica el material obtenido después de la fundición.
7. «Mena» es una alternativa técnica válida en español para ciertos contextos mineros, pero la interfaz debe escoger una sola forma. La recomendación es «Mineral de hierro» y «Mineral de cobre» por claridad general en español latinoamericano.

**Precisión sobre el carbón:** el Servicio Geológico Mexicano clasifica los combustibles fósiles (incluido el carbón) como recursos energéticos, separados de los minerales metálicos; también define la mena como el mineral del que se extrae el elemento útil y señala que el término se utiliza principalmente para minerales metálicos. El National Park Service describe el carbón como una roca sedimentaria orgánica. Por ello, «Carbón / Coal» es la recomendación para el recurso y el combustible; «Mena de carbón / Coal ore» no se recomienda para Deepstar Foundry. <https://www.sgm.gob.mx/Web/MuseoVirtual/Aplicaciones_geologicas/Yacimientos-minerales.html> <https://home.nps.gov/subjects/geology/gri-glossary-of-geologic-terms.htm>

**Precisión sobre mena y mineral:** la RAE/ASALE define *mena* como el mineral del que se extrae un metal tal y como aparece en el yacimiento. Es un término técnicamente válido y usado en minería latinoamericana, pero puede ser menos inmediato para una parte del público general. La propuesta es mantener «Mineral de hierro / Iron ore» y «Mineral de cobre / Copper ore» como etiquetas de interfaz claras, y reservar «mena» para documentación técnica cuando aporte precisión. <https://temporalweb.asale.org/diccionario-estudiante/mena> <https://www.sgm.gob.mx/Web/MuseoVirtual/Aplicaciones_geologicas/Yacimientos-minerales.html>

**Compatibilidad con el prototipo actual (D-070):** las claves técnicas se conservan, pero las etiquetas se alinean con los nombres aprobados: `BLOCK_STONE_NAME = Roca común / Common rock`, `ORE_COAL_NAME = Carbón / Coal`, `ORE_COPPER_NAME = Mineral de cobre / Copper ore` y `ORE_IRON_NAME = Mineral de hierro / Iron ore`. La clave `BLOCK_STONE_NAME` identifica la celda que produce el perfil `stone`; no se renombra para no romper referencias. «Piedra / Stone» y «Madera / Wood» son nombres canónicos del catálogo, pero sus claves de inventario se incorporarán cuando exista una interfaz que muestre esos objetos. El CSV continúa teniendo 118 claves únicas.

**Fundamento externo:** el USGS distingue mineral, roca y depósito mineral, y reserva «veta» para una forma geológica específica; Factorio en español usa «Carbón», «Mena de hierro» y «Mena de cobre», mientras que el GDD de Deepstar Foundry debe priorizar su propio español latinoamericano neutral y mantener consistencia interna. Las fuentes son referencias terminológicas, no reglas que obliguen a copiar el vocabulario de otro juego.

### 4.4 Reglas para términos históricos

Las decisiones aprobadas antiguas pueden conservar la terminología utilizada cuando se escribieron. No se reescribirán para simular que siempre usaron los nombres nuevos. En cambio, los documentos descriptivos vigentes, las fichas nuevas, las recetas y la interfaz deben usar los nombres canónicos aprobados.

Cuando una expresión histórica sea necesaria para rastrear una decisión, se puede indicar una sola vez la equivalencia, por ejemplo: «el antiguo “módulo de picar” se denomina ahora **Módulo de minería** según D-068».

### 4.5 Distinciones terminológicas adicionales para el catálogo futuro

Estos nombres son recomendaciones de vocabulario; no aprueban la incorporación de nuevos recursos, recetas ni tecnologías.

| Concepto | Español latinoamericano recomendado | English recomendado | Distinción necesaria |
|---|---|---|---|
| Carbón fósil extraído | Carbón | Coal | Combustible fósil. No es «carbono» ni una mena metálica. |
| Combustible procesado a partir de madera | Carbón vegetal | Charcoal | Debe distinguirse del carbón fósil aunque ambos puedan alimentar hornos o máquinas. |
| Elemento químico C | Carbono | Carbon | Elemento químico; no es el recurso combustible «carbón». |
| Combustible sólido obtenido por coquización | Coque | Coke | Producto industrial distinto del carbón bruto; no añadirlo hasta definir la cadena de procesamiento. |
| Roca que contiene concentraciones de carbón | Roca carbonífera | Coal-bearing rock | Usar solo si el diseño visual representa una matriz de roca con carbón incrustado; si la celda representa carbón sólido, el nombre corto es «Carbón». |
| Formación tabular de carbón | Manto de carbón | Coal seam | Término geológico más adecuado para una acumulación tabular; no llamar «veta» automáticamente a todos los depósitos de carbón. |
| Roca de cobertura sin objetivo mineral | Roca de recubrimiento | Overburden / cover rock | Solo si se incorpora una capa geológica con esa función; no confundir con ganga. |
| Minerales acompañantes sin interés de extracción | Ganga | Gangue | Material mineral que acompaña a la mena; no equivale necesariamente a toda la roca estéril. |
| Roca sin concentración aprovechable | Roca estéril | Barren rock / waste rock | Roca cuyo contenido útil no alcanza el criterio de aprovechamiento. No usar como sinónimo de roca común en todos los contextos. |
| Roca sedimentaria industrial | Caliza | Limestone | Recurso natural; no confundir con cal, cemento ni concreto. |
| Producto obtenido al calcinar caliza | Cal | Lime | Material procesado diferente de la caliza original. |
| Ligante de construcción | Cemento | Cement | Ingrediente aglutinante; no es lo mismo que concreto. |
| Mezcla endurecida de construcción | Concreto | Concrete | Material compuesto, no sinónimo de cemento. Mantener «concreto» como candidato latinoamericano; no alternar con «hormigón» en la interfaz. |
| Mineral natural de sílice cristalina | Cuarzo | Quartz | Mineral cristalino compuesto por SiO₂; es una forma cristalina de sílice, no sinónimo de silicio. |
| Dióxido de silicio (SiO₂) en formas naturales o industriales | Sílice | Silica | Nombre general del material SiO₂; el cuarzo es una forma mineral cristalina de sílice. No tratar cuarzo y sílice como dos sustancias químicamente distintas ni como recursos intercambiables sin una razón de diseño. |
| Elemento químico Si | Silicio | Silicon | Elemento distinto de la sílice; se obtiene mediante procesamiento/reducción de una materia prima rica en SiO₂, no se recoge como si fuera cuarzo. Si se usa para electrónica, requiere una cadena industrial explícita. |
| Roca/mineral de aluminio sin procesar | Bauxita | Bauxite | Materia prima heterogénea para producir alúmina; no llamar «aluminio» al bloque de bauxita. |
| Intermedio refinado de aluminio | Alúmina | Alumina | Óxido de aluminio obtenido al refinar bauxita; candidato, no recurso aprobado. |
| Metal obtenido de la alúmina | Aluminio | Aluminum | Metal procesado; para inglés del proyecto se recomienda la grafía «Aluminum» por consistencia con el vocabulario industrial de juegos, salvo que se elija una variante británica global. |
| Fluido fósil extraído | Petróleo crudo | Crude oil | Mezcla líquida natural de hidrocarburos. «Petróleo» puede usarse como nombre corto cuando el contexto sea claro; «hidrocarburos» es la familia química y «productos petrolíferos» son resultados de refinación. |
| Elemento químico S | Azufre | Sulfur | Recurso elemental; reservar «sulfuro» para compuestos que contengan azufre. |

### 4.6 Modelo de clasificación de recursos

Para evitar que el catálogo se convierta en una lista plana, cada recurso debería pertenecer a una familia funcional. La familia permite agrupar y filtrar; el nombre del objeto sigue describiendo el material concreto.

| Familia | Ejemplos actuales o candidatos del GDD | Uso orientativo |
|---|---|---|
| Minerales metálicos (menas) | Hierro, cobre; más adelante bauxita, níquel | Metales, aleaciones, mecánica y electrónica. |
| Combustibles fósiles | Carbón; más adelante petróleo y gas natural | Energía y cadenas químicas. |
| Rocas/minerales industriales | Piedra, grava, caliza, cuarzo/sílice | Construcción, abrasivos, vidrio y procesos industriales. |
| Recursos líquidos | Agua; petróleo crudo si se aprueba | Lavado, refrigeración, procesos y química. |
| Recursos biológicos | Madera y futuros productos vegetales | Combustible inicial, materiales y química biológica si se diseña. |
| Materiales procesados | Lingotes, alúmina, cal, cemento, concreto, vidrio | Ingredientes de fabricación y construcción. |
| Componentes fabricados | Placas, barras, cables, engranajes, circuitos | Piezas de máquinas e infraestructura; no son bloques del terreno por defecto. |

**Reglas adicionales:**

1. No crear un recurso solo para añadir variedad visual. Debe tener una función de progresión, receta, construcción, combustible o exploración.
2. Separar recurso bruto, producto procesado y componente fabricado. Ejemplo: Mineral de hierro → Lingote de hierro → Placa de hierro.
3. No tratar «cuarzo», «sílice» y «silicio» como nombres alternativos del mismo objeto.
4. No tratar «bauxita» y «aluminio» como la misma materia: uno es la materia prima y el otro el metal obtenido tras procesos.
5. No tratar «carbón», «carbón vegetal», «coque» y «carbono» como sinónimos.
6. Reservar unidades y magnitudes para el tipo apropiado: una reserva de bloque/depósito es una cantidad de recurso; una receta produce objetos; la potencia es W/kW y la energía es J/MJ.

### 4.7 Terminología geológica aprobada por D-071

D-071 armoniza los nombres visibles nuevos con el modelo de D-046 y D-047. D-046 conserva su redacción histórica «depósitos minerales» como término general; otras decisiones y explicaciones anteriores utilizaron «veta» con un alcance más amplio. No se reescriben las decisiones históricas: la convención aprobada se aplica al contenido nuevo y a las futuras interfaces.

- **Yacimiento mineral / Mineral deposit:** nombre visible general del cuerpo geológico generado en el mundo.
- **Depósito mineral / Mineral deposit:** sinónimo técnico/histórico que se conserva al citar D-046 o explicar terminología geológica; no se utilizará como una segunda etiqueta de interfaz.
- **Veta / Vein:** morfología alargada asociada a fracturas; es un subtipo, no el nombre genérico de todos los yacimientos.
- **Manto de carbón / Coal seam:** formación tabular o estratiforme de carbón.
- **Afloramiento / Outcrop:** parte del yacimiento expuesta en superficie.
- **Indicio geológico / Geological clue:** pista visible del terreno que puede sugerir mineralización, sin confirmarla.
- **Anomalía de prospección / Prospecting anomaly:** señal indirecta producida por la lectura del escáner. Orienta la exploración, pero no confirma por sí sola el yacimiento.
- **Ocurrencia mineral / Mineral occurrence:** concentración natural de interés geológico que no implica por sí misma un yacimiento de tamaño o calidad explotable.
- **Recurso mineral / Mineral resource:** concentración natural identificada o estimada con distintos grados de certeza.
- **Reserva mineral / Mineral reserve:** parte de un recurso recuperable en condiciones técnicas y económicas definidas. No equivale a la cantidad total de material que existe en el subsuelo.
- **Reserva interna del bloque:** contador técnico de unidades almacenadas en un voxel, conforme a D-021. Es una abstracción del juego, no una reserva económica.
- **Contenido restante / Remaining contents:** etiqueta visible aprobada para el contador de unidades que quedan dentro de un bloque.
- **Cantidad accesible / Accessible amount:** parte del contenido que una máquina concreta puede extraer ahora, teniendo en cuenta profundidad, cobertura, dureza y alcance.

La primera señal del escáner, según D-047, comunica una zona/dirección probable e intensidad aproximada. No se debe presentar como «Yacimiento confirmado» ni revelar coordenadas exactas, profundidad o reserva. Las pistas visuales pueden aparecer como «Indicios geológicos»; la señal indirecta del equipo como «Anomalía de prospección detectada».

Esta convención no modifica la generación determinista, la clasificación por tamaño/riqueza, las reservas por bloque, la extracción ni la precisión funcional aprobada en D-046/D-047.

### 4.8 Nomenclatura de materiales industriales y componentes — R-021, pendiente

Los nombres de esta sección son candidatos, no una aprobación de recetas ni de nuevos objetos. Se usarán únicamente si el material entra en una cadena con una función concreta.

| Forma o función | Español latinoamericano propuesto | English propuesto | Criterio |
|---|---|---|---|
| Pieza metálica plana | Placa de hierro / Placa de cobre | Iron plate / Copper plate | Material semielaborado para estructuras y componentes; no es un bloque voxel. |
| Pieza metálica alargada | Barra de hierro / Barra de cobre | Iron rod / Copper rod | Nombre provisional; decidir «barra» o «varilla» según su geometría. No crear dos formas equivalentes. |
| Conductor fino | Alambre de cobre | Copper wire | Candidato para bobinas o electrónica si se necesita un conductor distinto del cable. |
| Conductor preparado o aislado | Cable de cobre | Copper cable | Separarlo del alambre solo si aislamiento, construcción o función cambian recetas y usos. |
| Componente de transmisión mecánica | Engranaje de hierro | Iron gear | Pieza funcional para mecanismos; no es una máquina completa. |
| Componente electrónico | Circuito electrónico | Electronic circuit | Componente funcional; no confundirlo con una placa de circuito si el soporte físico no se modela aparte. |
| Componente eléctrico | Bobina de cobre | Copper coil | Candidato para sensores, motores o generadores cuando tenga una función propia. |
| Material biológico preparado | Tablón de madera | Wooden plank | Candidato si la madera preparada habilita construcciones o recetas distintas de la madera en bruto. |
| Material de construcción | Ladrillo de piedra / Bloque de piedra | Stone brick / Stone block | Elegir según aspecto y función; no confundir con Piedra / Stone extraída. |
| Aleación | Acero | Steel | Material distinto del hierro; recetas y método de producción siguen pendientes. |

**Reglas para las formas industriales:**

- **Placa / Plate:** pieza plana fabricada. Es un objeto de inventario, no un bloque colocable por defecto.
- **Barra / Rod:** pieza sólida alargada. Si la forma fuera muy fina o cilíndrica, se puede valorar «Varilla / Rod»; no mantener «barra» y «varilla» como objetos separados sin una función y geometría distintas.
- **Alambre / Wire:** conductor metálico fino.
- **Cable / Cable:** uno o varios conductores preparados o aislados. Mantenerlo separado de alambre solo si la distinción afecta su aspecto, instalación o recetas.
- **Tubo / Pipe:** pieza hueca destinada a conducir fluidos; no es una barra sólida.
- **Engranaje / Gear:** componente dentado de transmisión; no es sinónimo de mecanismo completo.
- **Circuito electrónico / Electronic circuit:** componente funcional; «placa de circuito / circuit board» se reserva para el soporte físico si el juego lo representa por separado.

Cada material nuevo debe justificar su icono, modelo, clave de localización, espacio de inventario y presencia en recetas. No añadir trituración, lavado, concentración, refinado, aleación o moldeo como etapas obligatorias solo por realismo. Una etapa se incorpora cuando aporta una decisión jugable: separar ganga, mejorar rendimiento, escoger una ruta de producción, obtener un subproducto útil o habilitar una tecnología.


## 5. Distinciones importantes: taladro, perforadora y minería

La palabra «taladro» no es incorrecta. Es apropiada para describir la herramienta compacta que aparece en la mano del robot. Sin embargo, conviene evitar usarla como nombre genérico de toda la maquinaria minera.

Nomenclatura aprobada por D-068:

- **Taladro compacto:** forma física que adopta la extremidad del robot al realizar la tarea.
- **Módulo de minería:** módulo corporal instalado que permite que el robot realice la acción de minar.
- **Perforadora minera:** máquina industrial fija que excava el terreno verticalmente.
- **Perforadora minera de combustión:** primer modelo industrial.
- **Perforadora minera eléctrica:** modelo posterior.

Esta distinción deja claro si el jugador está hablando de una herramienta corporal o de una instalación industrial.

En inglés se conservará la misma distinción conceptual:
- Compact drill: herramienta física.
- Mining module: módulo del robot.
- Mining drill: máquina industrial.
- Combustion mining drill / Electric mining drill: modelos por fuente energética.

## 6. Fichas de máquina y datos localizables

Los datos de una máquina nunca deben utilizar su nombre mostrado como identificador interno.

Ejemplo de identificadores técnicos estables:

- `machine.mining_drill.combustion`
- `machine.mining_drill.electric`
- `module.robot.mining`
- `module.robot.woodcutting`
- `machine.furnace.stone`
- `machine.inserter.combustion`
- `logistics.belt_splitter.basic`
- `resource.iron_ore`
- `resource.copper_ore`
- `resource.coal`
- `resource.stone`
- `resource.wood`
- `resource.charcoal` (future candidate)
- `resource.limestone` (future candidate)
- `resource.quartz` (future candidate)
- `resource.sulfur` (future candidate)
- `material.iron_ingot`
- `material.copper_ingot`
- `material.alumina` (future candidate)
- `material.aluminum_ingot` (future candidate)
- `logistics.inserter.basic`
- `logistics.inserter.burner`
- `logistics.conveyor_splitter.basic`

Los identificadores son ejemplos de esquema; el formato definitivo puede ser mayúsculas con guiones bajos para claves de traducción. Una vez utilizado en partidas guardadas o datos persistentes, un ID no debe cambiar solo porque cambie el nombre visible.

La ficha de datos de cada máquina debe referenciar una clave traducible, no almacenar directamente «Perforadora minera de combustión» como nombre fijo. La lógica debe consultar el ID estable y la interfaz solicitar su texto para el idioma actual.

## 7. Arquitectura de localización recomendada en Godot

### 7.1 Claves únicas, no nombres visibles como claves

Godot recomienda utilizar identificadores únicos para cadenas de juegos porque permiten corregir o renombrar un texto sin tener que modificar la referencia que utilizan las traducciones.

Ejemplos:
- `MACHINE_MINING_DRILL_COMBUSTION_NAME`
- `MACHINE_MINING_DRILL_COMBUSTION_DESCRIPTION`
- `MODULE_ROBOT_MINING_NAME`
- `RESOURCE_IRON_ORE_NAME`
- `UI_FUEL_ENERGY_REMAINING`
- `UI_OUTPUT_BLOCKED`
- `STATUS_NO_ACCESSIBLE_RESOURCE`
- `LOGISTICS_CONVEYOR_BELT_NAME`
- `LOGISTICS_INSERTER_NAME`
- `LOGISTICS_CONVEYOR_SPLITTER_NAME`
- `LOGISTICS_BELT_LANE_NAME`
- `LOGISTICS_INSERTER_BURNER_NAME`

No se utilizará el texto visible en pantalla como lógica de recetas, clasificación de recursos, guardado o identificación de máquinas.

### 7.2 Archivo de traducción

Para las primeras dos lenguas se utiliza un CSV UTF-8 versionado en Git, editable como una tabla:

`keys,es,en`

La primera columna contiene IDs estables; las otras columnas contienen las traducciones. Cada clave debe ser única. Godot importa CSV como traducciones y permite configurar el importador desde el editor.

El archivo inicial está en `prototypes/godot_android/translations/game.csv`. Contiene 118 claves bilingües, entre ellas menús, controles, pantalla/gráficos, HUD, diagnóstico, benchmark, nombres de bloques minables y los tres nombres canónicos aprobados. Godot importa el CSV a los recursos `game.es.translation` y `game.en.translation`, registrados en `project.godot`. Si el proyecto crece hasta necesitar comentarios de traductor, cadenas largas, revisión de traducciones o colaboración externa, podemos migrar a gettext PO sin cambiar los IDs de los textos.

Godot también admite PO; tiene mejores herramientas para traducción colaborativa y control de cambios de strings, a cambio de una sintaxis y mantenimiento algo más complejos.

### 7.3 Plurales y textos dinámicos

No formar frases concatenando palabras y números. La gramática cambia entre idiomas y el plural no siempre se resuelve con añadir una «s».

Ejemplo conceptual:
- Incorrecto: `cantidad + " mineral"`.
- Correcto: una clave traducible con la cantidad y la forma plural gestionadas por el sistema de traducción.

Godot 4.7.2 debe ser la referencia de implementación. La documentación de Godot 4.7/4.8 confirma que las formas plurales y contextos en CSV están disponibles desde Godot 4.6, y que `tr_n()` se utiliza para las variantes plurales. Se validará el comportamiento en la versión exacta fijada antes de introducirlo en producción. Para nombres idénticos con significados diferentes se usarán IDs distintos o contextos de traducción.

### 7.4 Formato numérico y unidades

- Mantener unidades físicas comunes: W, kW, MW, J, MJ, m, s, ítems/s, etc.
- Localizar el formato de números: por ejemplo, `0,25` en español y `0.25` en inglés.
- No traducir ni modificar los valores internos para que coincidan con la forma mostrada.
- Las unidades se guardan en datos normalizados y se presentan de acuerdo con la localización.
- Utilizar el formateador de números del motor o una función central de formato, no crear formatos independientes en cada interfaz.

### 7.5 Selección de idioma

La versión del juego implementa una primera base que:
- detecta el idioma del dispositivo en el primer inicio y usa inglés si el dispositivo está en inglés; para los demás idiomas no disponibles utiliza español latinoamericano;
- permite elegir Automático, Español (Latinoamérica) o English desde Ajustes;
- guarda la preferencia en `user://deepstar_settings.cfg`, sección `language`, clave `preferred_language` (`auto`, `es-419` o `en`);
- conserva la selección manual entre sesiones;
- cambia los textos visibles del menú y HUD al instante, sin reiniciar la partida;
- mantiene separados los IDs técnicos de los nombres traducidos.

La cobertura actual es una primera fase: menú principal, ajustes, controles, gráficos, panel DBG, benchmark, informes y nombres de los bloques minables están conectados. Los cinco nombres logísticos aprobados por D-069 ya forman parte del glosario, pero sus claves no se añaden todavía al CSV de 118 entradas porque el prototipo no tiene aún catálogo ni interfaz funcional de esas máquinas. Se incorporarán al CSV cuando esos elementos se integren, junto con sus descripciones y estados. Los futuros menús de máquinas, recetas, inventario, tutoriales, tecnologías y lore deberán añadir sus propias claves antes de considerarse localizados.

La opción de idioma debe tener los nombres mostrados «Español (Latinoamérica)» y «English».

## 8. Reglas editoriales y control de calidad

Cada término nuevo debe tener:
- ID estable.
- Nombre español.
- Nombre inglés.
- Categoría (máquina, herramienta, recurso, bloque, proceso, estado, interfaz, lore).
- Descripción funcional.
- Contexto de uso y posibles términos prohibidos o confundibles.
- Estado: propuesto, aprobado, retirado.

Control de calidad antes de aprobar una traducción:
1. Comprobar que el término describe exactamente el mismo objeto en ambos idiomas.
2. Revisar que su nombre no colisione con otro objeto o con un recurso del inventario.
3. Comprobar la longitud en botones, paneles y pantallas de móvil.
4. Revisar plurales, cantidades y frases dinámicas.
5. Probar caracteres acentuados, eñes, apóstrofos y caracteres especiales en el dispositivo Android.
6. Buscar strings sin traducir y entradas no utilizadas.
7. Probar el cambio de idioma con la partida abierta y después de cerrar/reabrir el juego.
8. Verificar que partidas guardadas, recetas y lógica no cambian al cambiar el idioma.

La build de CI debe comprobar que las claves usadas existen en ambos idiomas y que no hay IDs duplicados. Una traducción vacía debe generar un fallo o una alerta visible en CI, no aparecer silenciosamente como una cadena técnica.

## 9. Ejemplo de panel de la perforadora

Etiquetas recomendadas para la interfaz; todavía son candidatas:

| Español latinoamericano | English |
|---|---|
| Combustible | Fuel |
| Energía restante | Fuel energy remaining |
| Progreso de extracción | Mining progress |
| Productos de salida | Output products |
| Recursos accesibles | Accessible resources |
| Sin combustible | No fuel |
| Sin recursos accesibles | No accessible resources |
| Material demasiado duro | Material too hard |
| Salida bloqueada | Output blocked |
| Trabajando | Working |
| En espera | Idle |

La etiqueta «Energía restante» reemplaza la frase técnica ambigua «desgaste de una unidad de combustible» en la interfaz. La máquina no está desgastando el combustible mecánicamente; está consumiendo la energía que contiene.

## 9.1 Convención aprobada y propuesta para recursos, bloques, geología y objetos

D-070 fija los seis nombres de recursos iniciales; D-071 aprueba la terminología geológica general y establece «Yacimiento mineral» como nombre visible, porque D-019, D-038, D-047 y parte del texto explicativo anterior usaron «veta» ampliamente, mientras que D-046 utiliza «depósitos minerales» como término general.

### 9.1.1 Nombres de recursos aprobados por D-070

| Concepto | Español latinoamericano | English | Uso |
|---|---|---|---|
| Recurso metálico de hierro | **Mineral de hierro** | **Iron ore** | Producto sin procesar que se extrae y transporta. |
| Recurso metálico de cobre | **Mineral de cobre** | **Copper ore** | Producto sin procesar que se extrae y transporta. |
| Combustible fósil | **Carbón** | **Coal** | Recurso energético; no llamarlo «Mineral de carbón». |
| Bloque del terreno no mineralizado | **Roca común** | **Common rock** | Bloque voxel del que se obtiene Piedra. |
| Producto al extraer roca común | **Piedra** | **Stone** | Recurso apilable/transportable; no es el nombre del bloque no excavado. |
| Recurso vegetal obtenido de árboles | **Madera** | **Wood** | Materia prima biológica y combustible inicial. |

Las etiquetas visibles del CSV actual siguen sus IDs técnicos: `BLOCK_STONE_NAME` muestra Roca común y `ORE_COAL_NAME` muestra Carbón. Las etiquetas de hierro y cobre ya correspondían a los nombres aprobados. La localización continúa teniendo 118 claves únicas; no se añaden nombres de inventario para Piedra y Madera hasta que exista una interfaz de inventario que los utilice.

### 9.1.2 Cuatro niveles que no deben confundirse

1. **Depósito geológico:** formación o zona del subsuelo en la que se concentra uno o varios materiales.
2. **Bloque voxel:** celda individual del mundo que representa roca o material mineralizado y conserva su reserva interna según D-021.
3. **Recurso extraído:** material que sale del bloque y entra al inventario, al almacenamiento de salida o a una cinta.
4. **Material procesado o componente:** resultado de fundición, refinado o fabricación, por ejemplo lingote o placa.

Ejemplo: un depósito de hierro contiene bloques de mineral de hierro; cada bloque tiene una reserva interna; al extraerlo, genera Mineral de hierro; la fundición produce Lingote de hierro; una receta posterior puede convertirlo en Placa de hierro.

### 9.1.3 Terminología geológica aprobada por D-071

| Concepto | Español aprobado | English aprobado | Alcance |
|---|---|---|---|
| Cuerpo geológico general | **Yacimiento mineral** (nombre visible recomendado) | **Mineral deposit** | Cuerpo o zona geológica con concentración de materiales de interés. Puede ser masivo, diseminado, lenticular, estratiforme o tener morfología de veta. En español latinoamericano también se encuentra «depósito de minerales»; se recomienda «yacimiento mineral» como etiqueta del juego. |
| Concentración mineral sin confirmar como yacimiento explotable | Ocurrencia mineral | Mineral occurrence | Término técnico para una concentración mineral que puede tener interés geológico sin implicar tamaño, ley o viabilidad suficientes para explotarla. No necesita mostrarse al jugador. |
| Forma alargada relacionada con fracturas | Veta mineral | Mineral vein | Subtipo morfológico de yacimiento, no sinónimo de todo cuerpo mineralizado. |
| Formación tabular o estratiforme de carbón | Manto de carbón | Coal seam / coal bed | Capa de carbón alojada entre estratos; no llamarla veta si su geometría es estratiforme. |
| Parte de una formación visible en superficie | Afloramiento | Outcrop | Parte de una unidad o cuerpo geológico que aparece expuesta en la superficie. |
| Pista visual observable en el terreno | Indicio geológico | Geological clue | Coloración, roca, cristales o formas superficiales que sugieren una formación; es una pista, no una confirmación de depósito. |
| Señal detectada por el escáner | Anomalía de prospección / Anomalía detectada | Prospecting anomaly / Detected anomaly | Señal indirecta que puede indicar mineralización. No confirma por sí sola que exista un yacimiento, ni fija su centro, profundidad o reserva. D-047 conserva que la primera señal indica una zona/dirección probable e intensidad aproximada. |
| Concentración natural conocida o estimada | Recurso mineral | Mineral resource | Material natural cuya localización, cantidad o calidad se conoce o estima con distintos grados de certeza. |
| Cantidad económicamente recuperable | Reserva mineral | Mineral reserve | Parte de un recurso que puede recuperarse bajo condiciones técnicas y económicas definidas; no es sinónimo de todo el material geológico existente. |

**Compatibilidad con D-046 y D-047:** D-046 utiliza «depósito mineral» como categoría general; D-019, D-038, D-047 y parte de textos explicativos anteriores emplearon «veta» de forma amplia. D-071 establece que los textos nuevos del juego utilicen **«Yacimiento mineral / Mineral deposit»** como nombre visible general, «veta mineral» y «manto de carbón» como morfologías específicas, «indicio geológico» para las pistas superficiales y «anomalía de prospección» para la señal indirecta del escáner. Esto no cambia la generación, las reservas por bloque ni el funcionamiento de prospección aprobado en D-046/D-047. La terminología visible nueva debe seguir D-071; las referencias históricas mantienen su redacción original.

### 9.1.4 Recurso, reserva y cantidad accesible en Deepstar Foundry (D-071)

La terminología profesional distingue recurso mineral y reserva mineral según la certeza geológica y la posibilidad de recuperación. El USGS define las reservas como la parte del recurso que puede extraerse económicamente en el momento de la evaluación; el Servicio Geológico Mexicano también diferencia recursos identificados y reservas recuperables. Estas definiciones no deben copiarse literalmente como un modelo económico en el juego.

Para evitar confusiones, D-071 establece:

- **Ocurrencia mineral:** concentración natural que puede ser de interés geológico, aunque todavía no se haya confirmado como un yacimiento de tamaño/calidad explotable.
- **Yacimiento mineral:** cuerpo geológico generado en el mundo que contiene una o varias zonas mineralizadas.
- **Recurso mineral:** cantidad natural identificada o estimada dentro de un yacimiento; el grado de certeza depende de la información geológica disponible.
- **Reserva mineral (uso geológico/económico):** parte de un recurso recuperable bajo condiciones técnicas y económicas definidas. No se debe presentar como equivalente a todo el contenido geológico.
- **Reserva interna del bloque (uso técnico del juego):** contador de unidades que conserva cada voxel según D-021. Es una abstracción de jugabilidad, no una certificación minera ni una reserva económica profesional.
- **Contenido restante / Remaining contents (etiqueta de interfaz aprobada por D-071):** nombre sencillo para mostrar al inspeccionar un bloque cuántas unidades quedan dentro. Mantener «reserva interna» para documentación técnica y datos del sistema.
- **Cantidad accesible:** parte que una máquina concreta puede extraer ahora, teniendo en cuenta profundidad, bloques de cobertura, dureza compatible y alcance. No es lo mismo que el contenido restante de un solo bloque ni que la reserva total del yacimiento.
- **Cantidad estimada o señalada:** información que el escáner ha revelado con su nivel de precisión. D-047 no permite que el primer sensor muestre coordenadas exactas, profundidad ni reserva; solo una zona/dirección probable e intensidad aproximada de anomalía.

La primera señal del escáner debe llamarse «Anomalía detectada» o «Señal de prospección», no «Yacimiento encontrado». Esto evita afirmar que una señal indirecta confirma un depósito o revela su posición exacta. Las pistas visuales de la superficie se pueden denominar «Indicios geológicos».

## 10. Alcance y decisiones pendientes

### Estado de implementación inicial

La rama `feature/visual-slice-040` contiene `prototypes/godot_android/translations/game.csv`, los recursos importados de español e inglés configurados en `project.godot`, selección de idioma en Ajustes, preferencia guardada y cambio inmediato de textos. La CI importa los recursos y ejecuta pruebas de traducciones y cambio de idioma en la interfaz. Esta base no significa que todos los textos futuros del juego ya estén traducidos.

Confirmado por D-067:
- El juego tendrá español latinoamericano e inglés. La preferencia de producto se identifica como `es-419`/`en`; la capa de traducciones de Godot 4.7.2 utiliza `es`/`en`.

Confirmado por D-068:
- Módulo de minería / Mining module.
- Perforadora minera de combustión / Combustion mining drill.
- Horno de piedra / Stone furnace.

Confirmado por D-069:
- Cinta transportadora / Conveyor belt.
- Insertador / Inserter.
- Divisor de cintas / Conveyor splitter.
- Carril / Lane.
- Insertador a combustión / Burner inserter.

Confirmado por D-070:
- Mineral de hierro / Iron ore.
- Mineral de cobre / Copper ore.
- Carbón / Coal.
- Roca común / Common rock.
- Piedra / Stone.
- Madera / Wood.

Confirmado por D-071:
- Yacimiento mineral / Mineral deposit.
- Veta / Vein.
- Manto de carbón / Coal seam.
- Afloramiento / Outcrop.
- Indicio geológico / Geological clue.
- Anomalía de prospección / Prospecting anomaly.
- Contenido restante / Remaining contents.

Confirmado por el proyecto:
- El robot tiene módulos de minería y tala.
- La primera máquina automática es una perforadora minera de combustión.
- La perforación es vertical y puede extraer roca normal y minerales.
- La logística incluye cintas transportadoras, insertadores y divisores.
- El proyecto tiene horno de piedra como candidato inicial de máquina de fundición.

Todavía no aprobado:
- Los materiales industriales y componentes candidatos de R-021.
- Los términos concretos del resto del catálogo.
- Si «Módulo de tala / Woodcutting module» será el nombre final visible de la capacidad de tala del robot.
- El nombre y la traducción de todas las máquinas y recursos futuros.
- Los textos completos de interfaz, tutoriales, recetas y descripción de objetos.

## 11. Referencias de terminología y técnicas

- RAE/ASALE, «mena»: definición como mineral del que se extrae un metal tal y como se encuentra en el yacimiento: https://temporalweb.asale.org/diccionario-estudiante/mena
- Servicio Geológico Mexicano, «Yacimientos minerales»: clasificación de materias primas metálicas, no metálicas e industriales y combustibles fósiles; definiciones de mena, ganga, depósito, reserva, recurso y estéril: https://www.sgm.gob.mx/Web/MuseoVirtual/Aplicaciones_geologicas/Yacimientos-minerales.html
- Codelco Educa, Glosario de conceptos mineros: uso de «mena», «ganga», «ley de mineral» y otros términos de minería latinoamericana: https://www.codelcoeduca.cl/codelcoeduca/site/edic/base/port/glosario.html
- National Park Service, Glossary of Geologic Terms: coal como roca sedimentaria orgánica: https://home.nps.gov/subjects/geology/gri-glossary-of-geologic-terms.htm
- Factorio Wiki en español, «Carbón»: ejemplo de un juego de automatización que denomina «Carbón» al recurso combustible: https://wiki.factorio.com/Coal/es
- U.S. Geological Survey, Bauxite and Alumina Statistics and Information: la bauxita es materia prima heterogénea; alrededor del 85 % de la producción mundial se usa para fabricar alúmina, que alimenta la producción de aluminio: https://www.usgs.gov/centers/national-minerals-information-center/bauxite-and-alumina-statistics-and-information
- U.S. Geological Survey, Silicon Statistics and Information: distingue el elemento silicio del material sílice (SiO₂), que puede existir como cuarzo o cuarcita y sirve de materia prima industrial: https://www.usgs.gov/centers/national-minerals-information-center/silicon-statistics-and-information
- U.S. Geological Survey, Silica Statistics and Information: clasifica arena/grava silícea, cuarzo de alta pureza y otras formas de sílice industrial: https://www.usgs.gov/centers/national-minerals-information-center/silica-statistics-and-information
- U.S. Energy Information Administration, «Crude oil, petroleum products, and petroleum»: el petróleo crudo es una mezcla líquida de hidrocarburos; los productos petrolíferos resultan de su procesamiento: https://www.eia.gov/tools/faqs/faq.php?id=40&t=9
- Servicio Geológico Mexicano, «Yacimientos minerales»: usa «Depósito de minerales o Yacimiento Mineral» para describir una acumulación mineral formada por procesos geológicos; referencia para preferir «Yacimiento mineral» como nombre visible en español latinoamericano: https://www.sgm.gob.mx/Web/MuseoVirtual/Aplicaciones_geologicas/Yacimientos-minerales.html
- Codelco, Glosario de conceptos mineros: «Yacimiento» como masa de roca con minerales en cantidad suficiente para extracción; también define anomalías geofísicas como señales indirectas que orientan la exploración: https://www.codelco.com/nosotros/preguntas-frecuentes/glosario y https://www.codelcoeduca.cl/codelcoeduca/site/edic/base/port/glosario.html
- USGS, Interpretation of geochemical anomalies: una anomalía puede asociarse a mineralización, pero también tener otras causas y no confirma por sí sola un depósito; https://pubs.usgs.gov/of/1984/0782/report.pdf#page=21
- U.S. Geological Survey, From Maybe to Mineable: terms to describe mineral resources and reserves (agosto de 2026): distingue recursos no descubiertos, recursos identificados con distintos grados de certeza y reservas recuperables: https://www.usgs.gov/media/images/maybe-mineable-terms-describe-mineral-resources-and-reserves
- U.S. Geological Survey, NGMDB Geologic Map Feature Class Model — Outcrop: uso cartográfico del término para la intersección de una unidad geológica con una superficie de referencia; para el juego se conserva la definición visual sencilla de parte expuesta del depósito: https://pubs.usgs.gov/of/2005/1428/richard/index.html
- U.S. Energy Information Administration, Glossary — Coal: «coal bed» también se denomina «coal seam», base para «manto de carbón» cuando la geometría sea tabular: https://www.eia.gov/TOOLS/GLOSSARY/index.php?id=coal
- U.S. Geological Survey, Limestone — A Crucial and Versatile Industrial Mineral Commodity: la caliza es roca compuesta principalmente por carbonato de calcio y se usa como materia prima para cemento: https://pubs.usgs.gov/publication/fs20083089
- National Lime Association, Frequently Asked Questions: la caliza es materia prima; la cal (quicklime/hydrated lime) es un producto manufacturado, no la roca natural: https://www.lime.org/frequently-asked-questions/

- Godot 4.7 — Importing translations: https://docs.godotengine.org/en/4.7/tutorials/assets_pipeline/importing_translations.html
- Godot 4.7 — Localization using spreadsheets: https://docs.godotengine.org/en/4.7/tutorials/i18n/localization_using_spreadsheets.html
- Godot — Localization using gettext (PO): https://docs.godotengine.org/en/latest/tutorials/i18n/localization_using_gettext.html
- Godot — TranslationServer: https://docs.godotengine.org/en/latest/classes/class_translationserver.html
- Factorio Wiki — Inserters: https://wiki.factorio.com/inserters (referencia funcional para máquinas de transferencia de objetos).
- Factorio Wiki — localización española de Insertador: https://wiki.factorio.com/Inserter/es (referencia de uso de «Insertador» en español).
- Factorio Wiki — navegación española: https://wiki.factorio.com/Factorio%3ANavigation/es (referencia de «Insertador a combustión», «Cinta transportadora» y «Divisor»).
- Factorio Wiki — Transport belt: https://wiki.factorio.com/Transport_belt (terminología de cintas y carriles).
- Factorio Wiki — Splitter: https://wiki.factorio.com/Splitter (un divisor puede dividir, combinar y equilibrar flujos).
- Satisfactory Wiki — Conveyor Splitter: https://satisfactory.wiki.gg/wiki/Conveyor_Splitter (referencia de nombre explícito en inglés).
- Factorio Wiki — Coal (es): https://wiki.factorio.com/Coal/es (usa «Carbón», no «Mineral de carbón»).
- U.S. Geological Survey — Minerals 101: https://www.usgs.gov/science/science-explorer/minerals/minerals-101 (distingue mineral y roca).
- U.S. Geological Survey — Introduction to Mineral Deposit Models: https://pubs.usgs.gov/bul/b1693/html/bull1nzi.htm (distingue ocurrencia, depósito mineral y depósito de mena).
- Swedish Geological Survey — Ore deposit geology: https://www.sgu.se/en/itp308/knowledge-platform/chapter-9-ore-deposit-geology/ (distingue depósito, cuerpo mineralizado y reserva).
- U.S. Geological Survey — definición y morfología de vetas: https://pubs.usgs.gov/tei/486/report.pdf#page=9.
- Factorio Wiki — Quick start guide (es): https://wiki.factorio.com/Tutorial%3AQuick_start_guide/es (distingue carbón, mineral de cobre, mineral de hierro y piedra).
- Unicode CLDR — locale identifiers: https://www.unicode.org/reports/tr35/
- Unicode CLDR — Spanish locale data: https://www.unicode.org/cldr/charts/50/summary/es.html

## 12. Estado de implementación y prioridad

La rama `feature/visual-slice-040` ya contiene una primera base funcional de localización: CSV UTF-8 con 118 claves, recursos `es` y `en` registrados en Godot 4.7.2, selector Automático / Español (Latinoamérica) / English, preferencia persistente y cambio inmediato de idioma. CI valida importación, claves, referencias y cambio de idioma. Esta cobertura inicial no significa que máquinas, recetas, inventario, tutoriales, tecnologías y lore futuros ya estén localizados.

El proyecto conserva `es-419` como preferencia semántica del jugador y lo mapea al locale interno `es` de Godot 4.7.2. Unicode CLDR reconoce `es-419` como español latinoamericano; la tabla CSV usa `keys,es,en`, porque son los locales de traducción registrados en el motor fijado. No cambiar este mapeo sin una prueba automatizada de importación y ejecución.

El entregable activo sigue siendo validar físicamente la primera rebanada visual 0.4.0 en el Samsung SM-A035M. No ampliar el alcance de localización ni iniciar una nueva familia de sistemas hasta cerrar esa prueba. Después se ampliará la cobertura de textos conforme se implementen máquinas, recetas, inventario y progresión.
