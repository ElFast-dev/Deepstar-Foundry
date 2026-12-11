# Nomenclatura y localización — Deepstar Foundry

> **Estado:** requisito bilingüe confirmado; ocho términos canónicos aprobados por D-068 y D-069; primera base de localización implementada en la rama 0.4.0. El resto del catálogo sigue siendo propuesto hasta su aprobación.
> **Idiomas iniciales:** español latinoamericano y English.
> **Locales recomendados:** `es-419` y `en`.
> **Motor:** Godot 4.7.2-stable.
> **Decisiones relacionadas:** D-066, D-067, D-068 y D-069; dirección del proyecto y vocabulario actual en `docs/GDD.md`, `docs/DECISIONS.md` y `docs/LOGISTICS_ARCHITECTURE.md`.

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

Los ocho términos siguientes están **aprobados por D-068 y D-069** y son los nombres canónicos que deben utilizarse en contenido nuevo:

| Concepto | Español latinoamericano aprobado | English aprobado |
|---|---|---|
| Capacidad modular del robot para minar | **Módulo de minería** | **Mining module** |
| Primera máquina minera industrial | **Perforadora minera de combustión** | **Combustion mining drill** |
| Primera máquina de fundición | **Horno de piedra** | **Stone furnace** |
| Transporte de objetos | **Cinta transportadora** | **Conveyor belt** |
| Máquina de transferencia de objetos entre puntos | **Insertador** | **Inserter** |
| Máquina que divide/combina flujos de cintas | **Divisor de cintas** | **Conveyor splitter** |
| Carril longitudinal de una cinta | **Carril** | **Lane** |
| Versión de insertador que utiliza combustible | **Insertador a combustión** | **Burner inserter** |

Los demás términos de la tabla siguiente son candidatos recomendados, no decisiones definitivas. No sustituyen silenciosamente las expresiones que aparecen en decisiones históricas; las referencias antiguas se conservarán cuando describan el contexto de una decisión ya aprobada.

| Concepto | Español latinoamericano recomendado | English recomendado | Observaciones |
|---|---|---|---|
| Herramienta integrada del robot para extraer minerales | Módulo de minería | Mining module | **Aprobado por D-068.** La descripción explica que despliega un taladro compacto. |
| Módulo corporal para cortar árboles | Módulo de tala | Woodcutting module | Mantiene la función clara; no confundirlo con una herramienta manual separada. |
| Máquina de extracción inicial | Perforadora minera de combustión | Combustion mining drill | **Aprobado por D-068.** Distingue la máquina industrial del taladro compacto del robot. |
| Versión industrial eléctrica futura | Perforadora minera eléctrica | Electric mining drill | Mantiene la raíz de la familia y cambia solo la tecnología. |
| Máquina inicial fabricada principalmente con piedra | Horno de piedra | Stone furnace | **Aprobado por D-068.** Reservar «fundición» para el proceso. |
| Proceso de convertir mineral en metal | Fundición | Smelting | Nombre del proceso, no nombre de la máquina. |
| Máquina/categoría que realiza fundición | Horno de fundición / fundición | Smelter | La traducción y el nombre final dependen de la familia de hornos que se diseñe. |
| Transporte de objetos | Cinta transportadora | Conveyor belt | **Aprobado por D-069.** Usar siempre el mismo término en recetas, puertos y tutoriales. |
| Máquina de transferencia de objetos entre puntos | Insertador | Inserter | **Aprobado por D-069.** El objeto puede describirse como un brazo articulado, pero el nombre de categoría es «Insertador». |
| Máquina que divide/combina flujos de cintas | Divisor de cintas | Conveyor splitter | **Aprobado por D-069.** Puede dividir, combinar y balancear flujos según su configuración; el término completo evita ambigüedad. |
| Mineral de hierro como objeto del inventario | Mineral de hierro | Iron ore | Evitar alternarlo con «mena de hierro» en la interfaz. |
| Mineral de cobre como objeto del inventario | Mineral de cobre | Copper ore | Mantener paralelismo con hierro. |
| Bloque voxel que contiene hierro | Bloque de mineral de hierro | Iron ore block | Distinguir del objeto extraído que se guarda en inventario. |
| Bloque voxel que contiene cobre | Bloque de mineral de cobre | Copper ore block | Igual que el bloque de hierro. |
| Depósito geológico | Depósito mineral | Ore deposit | Concepto geológico, puede contener muchos bloques. |
| Formación geológica de un mineral | Veta de hierro / veta de cobre | Iron deposit / copper deposit | Usar «veta» para el cuerpo geológico; no para un solo ítem. |
| Roca ordinaria del terreno | Roca común | Common rock | Distinguir de «piedra», que es el producto extraído. |
| Producto de roca extraída | Piedra | Stone | Nombre de inventario y de receta. |
| Lingote de hierro | Lingote de hierro | Iron ingot | Forma de metal ya procesado. |
| Lingote de cobre | Lingote de cobre | Copper ingot | Forma de metal ya procesado. |
| Madera usada como combustible/producto | Madera | Wood | «Tronco» / «Log» se reservaría para un objeto que represente un tronco completo, si el juego lo incorpora. |
| Almacenamiento interno lógico de productos | Almacenamiento de salida | Output storage | En documentación técnica puede llamarse buffer de salida; en UI evitar «buffer». |
| Carril longitudinal de una cinta | Carril | Lane | **Aprobado por D-069.** Término espacial para cada uno de los dos flujos independientes de una cinta. |
| Versión de insertador que utiliza combustible | Insertador a combustión | Burner inserter | **Aprobado por D-069.** No forzar la traducción literal «combustion inserter». |
| Energía restante de la unidad de combustible actual | Energía restante | Fuel energy remaining | Más claro que «desgaste del combustible», que puede confundirse con daño o durabilidad. |
| Producto(s) almacenado(s) en la salida | Productos de salida | Output products | Etiqueta de interfaz. |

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
- `logistics.conveyor_belt.basic`
- `logistics.belt_splitter.basic`
- `resource.iron_ore`
- `resource.copper_ore`
- `resource.coal`
- `resource.stone`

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

La cobertura actual es una primera fase: menú principal, ajustes, controles, gráficos, panel DBG, benchmark, informes y nombres de los bloques minables están conectados. Los futuros menús de máquinas, recetas, inventario, tutoriales, tecnologías y lore deberán añadir sus propias claves antes de considerarse localizados.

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

## 9.1 Convención propuesta para recursos, bloques y objetos

Antes de ampliar el catálogo se debe mantener separada la identidad geológica, el bloque voxel del mundo y el objeto que entra al inventario:

- **Depósito mineral / Ore deposit:** cuerpo o zona geológica que agrupa recursos.
- **Veta de mineral de hierro / Iron ore vein:** formación geológica de hierro; mantener «veta» para la formación, no para cada unidad.
- **Bloque de mineral de hierro / Iron ore block:** celda voxel que el jugador puede excavar.
- **Mineral de hierro / Iron ore:** objeto extraído que puede transportarse y procesarse.
- **Piedra / Stone:** bloque común del mundo o producto extraído, según el contexto; si ambos tienen propiedades diferentes, sus IDs deben ser distintos aunque el nombre visible pueda coincidir en contextos distintos.

### Recomendación pendiente: carbón

El CSV actual muestra ORE_COAL_NAME = «Mineral de carbón». Recomiendo cambiar el nombre visible a **Carbón / Coal** cuando se apruebe la revisión de recursos. El carbón es un recurso combustible, no una mena metálica; la localización española de Factorio también lo llama «Carbón» y distingue este recurso de «Mineral de cobre» y «Mineral de hierro». No cambiar la clave ni el ID interno solo por renombrarlo.

La nomenclatura de inventario recomendada para la primera familia es:

| Recurso | Español latinoamericano recomendado | English recomendado |
|---|---|---|
| Carbón | Carbón | Coal |
| Mineral de cobre | Mineral de cobre | Copper ore |
| Mineral de hierro | Mineral de hierro | Iron ore |
| Piedra | Piedra | Stone |

Estas son propuestas editoriales, no una aprobación global de todos los nombres de recursos. El nombre de la celda voxel y el del objeto extraído deben poder diferenciarse en descripciones, documentación e IDs aunque la UI use un nombre corto cuando el contexto sea inequívoco.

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

Confirmado por el proyecto:
- El robot tiene módulos de minería y tala.
- La primera máquina automática es una perforadora minera de combustión.
- La perforación es vertical y puede extraer roca normal y minerales.
- La logística incluye cintas transportadoras, insertadores y divisores.
- El proyecto tiene horno de piedra como candidato inicial de máquina de fundición.

Todavía no aprobado:
- Los términos concretos del resto del catálogo.
- Si «Módulo de tala / Woodcutting module» será el nombre final visible de la capacidad de tala del robot.
- El nombre y la traducción de todas las máquinas y recursos futuros.
- Los textos completos de interfaz, tutoriales, recetas y descripción de objetos.

## 11. Referencias de terminología y técnicas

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
- Factorio Wiki — Quick start guide (es): https://wiki.factorio.com/Tutorial%3AQuick_start_guide/es (distingue carbón, mineral de cobre, mineral de hierro y piedra).
- Unicode CLDR — locale identifiers: https://www.unicode.org/reports/tr35/
- Unicode CLDR — Spanish locale data: https://www.unicode.org/cldr/charts/50/summary/es.html

## 12. Estado de implementación y prioridad

La rama `feature/visual-slice-040` ya contiene una primera base funcional de localización: CSV UTF-8 con 118 claves, recursos `es` y `en` registrados en Godot 4.7.2, selector Automático / Español (Latinoamérica) / English, preferencia persistente y cambio inmediato de idioma. CI valida importación, claves, referencias y cambio de idioma. Esta cobertura inicial no significa que máquinas, recetas, inventario, tutoriales, tecnologías y lore futuros ya estén localizados.

El proyecto conserva `es-419` como preferencia semántica del jugador y lo mapea al locale interno `es` de Godot 4.7.2. Unicode CLDR reconoce `es-419` como español latinoamericano; la tabla CSV usa `keys,es,en`, porque son los locales de traducción registrados en el motor fijado. No cambiar este mapeo sin una prueba automatizada de importación y ejecución.

El entregable activo sigue siendo validar físicamente la primera rebanada visual 0.4.0 en el Samsung SM-A035M. No ampliar el alcance de localización ni iniciar una nueva familia de sistemas hasta cerrar esa prueba. Después se ampliará la cobertura de textos conforme se implementen máquinas, recetas, inventario y progresión.
