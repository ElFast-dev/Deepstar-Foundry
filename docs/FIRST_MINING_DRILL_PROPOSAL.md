# Propuesta de diseño — primera perforadora minera de combustión

> **Estado:** propuesta en evaluación; D-066 confirma el reparto rotativo determinista entre las cuatro columnas y el caudal total de referencia. El resto de valores e interpretaciones siguen siendo propuestas hasta que se aprueben.
> **Propósito:** definir el papel, las reglas funcionales, las fórmulas, las interfaces y las necesidades técnicas de la primera máquina de extracción automatizada.
> **Decisiones relacionadas:** D-017 a D-023, D-031, D-033, D-039, D-041 a D-046, D-050 a D-054, D-064 y D-065.
> **Dirección visual:** D-063, voxel industrial estilizado.

## 1. Resumen de la propuesta del propietario

La máquina es la primera perforadora industrial a la que accede el jugador. Es fija, utiliza combustible y extrae los recursos situados bajo un área de 2 × 2. Se propone:

- Velocidad de minería: 0,25.
- Potencia térmica consumida mientras trabaja: 150 kW.
- Carbón de referencia: 4 MJ por unidad.
- Producción básica de hierro, cobre, carbón o piedra: 0,25 ítems/s.
- Aproximadamente siete ítems por unidad de carbón.
- Contaminación elevada por producto extraído.
- Reparto uniforme del trabajo entre las casillas de su área.
- Detención por falta de combustible, agotamiento de recursos o imposibilidad de producir.
- Límite de dureza: los materiales incompatibles se ignoran.
- Un puerto de salida fijo.
- Una interfaz que muestra combustible, desgaste de una unidad de combustible, progreso y producto.

La idea sirve como referencia inicial para una máquina de bajo nivel tecnológico. La descripción y las cifras base coinciden estrechamente con el taladro de minería de combustión de Factorio (área 2 × 2, 150 kW, velocidad 0,25, aproximadamente siete unidades por carbón, alta contaminación y los cuatro indicadores de interfaz). La fórmula de minería velocidad/tiempo también es la utilizada por Factorio. Esta coincidencia se conserva como referencia de balance, no como obligación de reproducir cada regla de ese juego.

Referencias:
- https://wiki.factorio.com/Burner_mining_drill
- https://wiki.factorio.com/Mining

## 2. Papel dentro de la progresión

La perforadora debe enseñar al jugador la primera automatización real de extracción:

1. El jugador obtiene madera y recursos manualmente.
2. Fabrica y coloca la perforadora sobre una zona geológica accesible.
3. Introduce combustible manualmente.
4. La máquina empieza a extraer bloques de forma física y progresiva.
5. El jugador recoge su producción o conecta un sistema logístico.
6. Más adelante descubre el carbón y puede aprovechar su mayor energía.
7. Después construye una red eléctrica y desbloquea una perforadora eléctrica, más grande y rápida.

La perforadora de combustión no debe volverse inútil al aparecer la eléctrica. Su función posterior puede ser la extracción auxiliar, instalaciones aisladas, recursos secundarios y puntos donde no compense ampliar una red eléctrica. Su menor huella, sencillez y autonomía energética constituyen su ventaja; su baja velocidad, necesidad de combustible y contaminación elevada son sus costes.

Esta función es compatible con D-043, D-031 y D-033: la primera máquina automatizada funciona con combustible, la madera está disponible al inicio y el carbón se descubre más adelante.

## 3. Geometría, colocación y área de trabajo

### 3.1 Propuesta de huella

Se recomienda estudiar una máquina con una huella horizontal de 2 × 2 celdas de construcción, equivalente a 2 × 2 m sobre la cuadrícula universal D-064. El área de extracción sería exactamente las cuatro columnas voxel verticales situadas bajo esa huella.

Conviene separar:

- **Huella de construcción:** espacio de la superficie reservado por la propia máquina.
- **Área de extracción:** las cuatro columnas X/Z que la máquina trabaja hacia abajo.
- **Volumen estructural:** altura y forma real de la carcasa, soportes, motor y mecanismo.
- **Volumen de servicio:** acceso a combustible, mantenimiento e interacción.
- **Puerto de salida:** posición y orientación física que rotan con la máquina según D-052 y D-065.

La huella 2 × 2 es una recomendación inicial, no una decisión aprobada. La altura exacta del conjunto todavía requiere diseño visual y comprobación de escala con el robot de 1,85 m.

### 3.2 Perforación vertical por columnas

La máquina debería trabajar sobre cuatro columnas independientes, una por cada posición X/Z de su área. En cada columna:

1. Se identifica el primer bloque sólido accesible.
2. Se comprueba si su material es compatible con la dureza máxima de la perforadora.
3. Si es compatible, se extrae progresivamente.
4. Al agotarse su reserva, el bloque desaparece y la perforadora puede avanzar al bloque siguiente de esa columna.
5. Si el bloque es demasiado duro, esa columna queda bloqueada; la máquina puede seguir trabajando en las demás columnas que sí tengan objetivos válidos.

La perforadora no debe atravesar un bloque demasiado duro para alcanzar un mineral que esté enterrado debajo. Eso permitiría saltarse la geología y debilitaría el valor de la excavación y la prospección.

### 3.3 Reparto uniforme entre las cuatro casillas

D-066 confirma emplear un **turno rotativo determinista** entre las columnas elegibles:

- Una sola operación de extracción se completa cada vez.
- Después de cada producto, la máquina selecciona la siguiente columna elegible.
- Todas las columnas activas reciben oportunidades equivalentes.
- Las columnas vacías o bloqueadas por dureza se omiten temporalmente.
- Si una columna se agota, las restantes reciben una proporción mayor del trabajo.
- Al aparecer un nuevo bloque accesible en una columna excavada, vuelve a entrar en el turno.

El rendimiento de 0,25 ítems/s es el rendimiento total de la máquina, no 0,25 por columna. Con cuatro columnas elegibles iguales, cada una recibe en promedio una cuarta parte del trabajo: 0,0625 ítems/s por columna, mientras el caudal total sigue siendo 0,25 ítems/s. De este modo se mantiene la cuenta energética propuesta de unos 6,67 productos por carbón.

Esta regla evita que las columnas centrales o una coordenada concreta reciban siempre prioridad y hace que la excavación sea visualmente uniforme. El estado del próximo turno debe persistir al guardar/cargar. D-066 confirma que 0,25 ítems/s es el caudal total de referencia para los recursos con tiempo base de 1 s.

## 4. Fórmulas de minería

Cada recurso tendrá datos propios, independientes de la máquina:

- Identificador del recurso y tipo de producto.
- Dureza.
- Tiempo base de extracción por unidad.
- Reserva del bloque, según D-021.
- Compatibilidad con categorías de herramientas, si el sistema lo necesita.

La perforadora tendrá:

- Velocidad base.
- Dureza máxima admitida.
- Potencia consumida cuando está trabajando.
- Área de trabajo.
- Tipo de operación: minería vertical por área.

La producción se calculará como:

`producción = velocidad_de_máquina / tiempo_de_minería_del_recurso`

Por ejemplo, con una velocidad 0,25 y un tiempo de minería de 1 segundo:

`0,25 / 1 = 0,25 ítems/s`

Si un material compatible necesita 2 segundos:

`0,25 / 2 = 0,125 ítems/s`

La dureza y el tiempo de minería deben tener funciones distintas:

- **Dureza:** determina si la perforadora puede trabajar ese material.
- **Tiempo de minería:** determina cuánto tarda en extraerlo si es compatible.

Así evitamos que un material muy duro se convierta solamente en una tarea lenta cuando debería exigir una tecnología superior.

La extracción debe consumir la reserva de cada bloque y mantener la regla D-021: cuando la reserva llega a cero, el bloque desaparece y deja un espacio excavado persistente.

### 4.1 Lectura de recursos disponibles

La interfaz debería mostrar los recursos que la perforadora puede alcanzar en su frente de trabajo actual, no revelar las reservas de capas profundas que todavía están cubiertas.

Esto es importante porque D-047 establece una prospección gradual: la máquina no debe convertirse en un escáner capaz de revelar automáticamente coordenadas, profundidad y reservas completas de depósitos enterrados.

Se puede mostrar un desglose de recursos extraíbles en la capa accesible (por ejemplo, piedra, hierro y cobre), y actualizarlo cuando la perforadora avanza hacia una nueva capa.

## 5. Energía y combustible

### 5.1 Consumo nominal

Valores propuestos:

- Carbón: 4 MJ.
- Consumo de la perforadora mientras trabaja: 150 kW.

`4 MJ / 150 kW = 26,6667 segundos`

A 0,25 ítems/s:

`26,6667 × 0,25 = 6,6667 ítems`

Por tanto, la frase "7 ítems por carbón" debe entenderse como rendimiento aproximado. El progreso parcial del siguiente ítem se conserva cuando se acaba el combustible.

### 5.2 Combustible inicial y progresión

D-033 ya establece que la madera es el primer combustible del juego y el carbón aparece más adelante. Por eso la perforadora debe disponer de una entrada de combustible genérica que acepte artículos marcados como combustibles compatibles, sin programar la máquina específicamente para carbón.

Como comparación con el balance de Factorio, la madera tiene 2 MJ y el carbón 4 MJ. Si Deepstar adoptara provisionalmente esos valores, una unidad de madera duraría unos 13,33 segundos y permitiría obtener unos 3,33 productos a la velocidad de referencia. Este valor de madera es una referencia, no una decisión de balance aprobada.

### 5.3 Reglas de consumo

- No consumir combustible cuando no haya objetivo válido.
- No consumir combustible cuando la salida esté bloqueada y el buffer lleno.
- Pausar el progreso cuando no haya energía disponible.
- Conservar el progreso parcial entre unidades de combustible.
- Mostrar cuánto combustible queda y cuánto falta para agotar la unidad actualmente en uso.
- Mantener el combustible separado del buffer de materiales y de la salida de productos.
- Permitir recarga manual inicialmente. La alimentación automática futura debe utilizar una entrada de combustible diferenciada, no el puerto de salida de minerales.

## 6. Salida de productos y logística

D-022 establece que las máquinas tienen un buffer interno de salida. D-045 indica que la perforadora puede producir piedra y distintos minerales en el mismo ciclo de perforación. D-051 a D-054 definen la transferencia mediante puertos y sistemas logísticos compatibles.

La recomendación es:

- Un único puerto físico de salida para la perforadora inicial.
- El puerto permanece fijo en el modelo y gira con la máquina.
- Un buffer interno limitado recoge productos de diferentes tipos.
- El puerto entrega productos a un receptor compatible: cinta, almacenamiento o entrada de otra máquina cuando exista una interfaz compatible.
- Las cintas conservan sus dos carriles según D-050 y D-053.
- Si la salida está bloqueada, los productos permanecen en el buffer.
- Cuando el buffer se llena, la perforadora se detiene y comunica el motivo, según D-022.
- No generar una cantidad ilimitada de objetos físicos sueltos en el suelo.

La expulsión del producto puede tener animación y un punto visual de entrega, pero los artículos deben circular por los inventarios y buffers lógicos, no convertirse obligatoriamente en nodos físicos individuales. Esto es coherente con los objetivos de rendimiento de la arquitectura logística.

El tamaño del buffer y la geometría exacta del puerto no están decididos.

## 7. Contaminación

La perforadora de combustión debería tener emisiones elevadas. Se recomienda definir una tasa de contaminación durante la operación y calcular la contaminación por producto como valor derivado:

`contaminación_por_producto = contaminación_por_segundo / producción_por_segundo`

Esto evita duplicar cifras y mantiene coherencia entre velocidad, dureza, consumo y contaminación.

Si un mineral compatible tarda más en extraerse y el consumo energético permanece en 150 kW mientras trabaja, su coste energético y contaminación por producto aumentarán. Ese es un incentivo natural para desarrollar una perforadora más avanzada.

En una fase posterior se puede hacer que la contaminación se acumule y se propague por el mundo, con efectos visuales y consecuencias ambientales. Hasta que esos efectos estén diseñados, la contaminación puede existir como dato simulado y feedback visual (por ejemplo, una salida de gases), pero no debe fingirse que ya hay consecuencias jugables aprobadas.

Para máquinas eléctricas, conviene contabilizar la contaminación en el generador que produce la electricidad, no duplicarla en cada máquina consumidora. De ese modo la electricidad no se trata automáticamente como energía completamente limpia: el resultado depende de cómo se haya generado.

No se fija aquí una cantidad numérica de contaminación.

## 8. Interfaz propuesta

Conservar los cuatro indicadores que propuso el propietario:

1. **Combustible disponible:** cantidad de artículos en la reserva de combustible.
2. **Desgaste de una unidad:** barra o indicador del porcentaje de energía restante en el combustible actual.
3. **Progreso de minería:** avance del siguiente producto, conservado entre combustibles y cambios de objetivo.
4. **Producto:** tipos y cantidades que están almacenados en la salida.

Añadir de forma compacta:

- Cantidad de recursos compatibles y accesibles en el frente actual.
- Estado de la perforadora.
- Estado del puerto o del buffer de salida.

Estados recomendados:
- Trabajando.
- Sin combustible.
- Sin recurso accesible.
- Material demasiado duro.
- Salida bloqueada.
- En espera.

Si existen varios problemas simultáneos, la interfaz puede mostrar más de una condición, pero debe destacar la razón que impide continuar.

## 9. Arquitectura de datos y comportamiento genérico

La idea de que las máquinas funcionen mediante datos es correcta y conviene convertirla en una regla central del proyecto.

En Godot se pueden usar recursos serializables como definiciones de datos. La clase `Resource` está pensada para almacenar datos, permite anidar recursos y guardarlos en disco: https://docs.godotengine.org/en/stable/classes/class_resource.html

Se recomienda separar:

### 9.1 Definiciones inmutables

**MachineDefinition**
- Identificador.
- Escena/modelo visual.
- Huella de construcción y altura.
- Área de trabajo.
- Velocidad base.
- Fuente de energía: combustión, eléctrica o ninguna.
- Consumo nominal.
- Combustibles aceptados y capacidad.
- Dureza máxima.
- Buffer y puertos.
- Tasa de contaminación.
- Integridad máxima opcional.

**ResourceDefinition**
- Identificador.
- Producto.
- Dureza.
- Tiempo base de minería.
- Reglas de compatibilidad.

**FuelDefinition**
- Identificador.
- Energía disponible en MJ.
- Factor de emisiones o multiplicador de contaminación.

**RecipeDefinition**
- Ingredientes.
- Productos.
- Tiempo base de fabricación.
- Categoría de máquina compatible.

### 9.2 Estado propio de cada máquina

El estado de una instancia debe permanecer separado de su definición compartida:

- Cantidad y energía restante de combustible.
- Progreso parcial.
- Columna que corresponde al siguiente turno.
- Buffer de salida.
- Estado de los puertos.
- Estado de funcionamiento.
- Integridad actual, solo si existe un sistema de daño.

Esto es especialmente importante en Godot porque los recursos cargados se almacenan en caché por ruta. Las definiciones compartidas no deben utilizarse como inventario o progreso mutable de cada máquina.

### 9.3 Comportamientos genéricos

El motor debe tener comportamientos reutilizables, no scripts únicos para cada variante de máquina:

- Extractor por área.
- Procesador de recetas.
- Generador.
- Consumidor eléctrico.
- Transportador.
- Transferidor.
- Almacenamiento.
- Distribuidor de objetos.

La perforadora de combustión y su versión eléctrica podrían compartir el comportamiento de extracción. Sus diferencias principales estarían en la velocidad, la huella, el área de trabajo, la fuente energética, los puertos y la contaminación.

Los datos pueden cambiar números, recetas, tamaños y capacidades sin modificar el código. No obstante, una mecánica realmente nueva —por ejemplo, un divisor que reparte objetos— necesita un comportamiento genérico que se implemente una vez y se configure mediante datos.

## 10. Recetas y tiempo de fabricación

La propuesta del propietario es adecuada:

`tiempo_efectivo = tiempo_base / velocidad_efectiva`

Para una máquina eléctrica:

`velocidad_efectiva = velocidad_base × satisfacción_de_red`

Por ejemplo, una receta de 8 segundos en una máquina con velocidad 2 tardaría 4 segundos cuando tiene energía completa. Con un suministro que solo cubre el 50 % de la demanda, la velocidad efectiva sería 1 y la receta tardaría 8 segundos.

La cantidad de ingredientes se descuenta al iniciar o completar una operación según una única regla general. La máquina debe reservar los ingredientes necesarios para no comenzar una receta que no puede completar; la política concreta de reservas y cancelaciones debe definirse para todo el sistema de recetas.

## 11. Red eléctrica y reparto proporcional

La idea del propietario coincide con un modelo de distribución energética probado en Factorio: si la demanda de una red supera su generación, la energía disponible se distribuye proporcionalmente y todas las máquinas activas reducen su velocidad. Por ejemplo, 180 kW disponibles ante una demanda de 300 kW producen una satisfacción del 60 %. https://wiki.factorio.com/Electricity

La recomendación para Deepstar es:

`satisfacción = min(1, potencia_disponible / demanda_activa)`

`velocidad_efectiva = velocidad_base × satisfacción`

Reglas:
- Cada red eléctrica conectada calcula su propia satisfacción.
- Las máquinas eléctricas que estén realizando trabajo reciben la misma proporción de su demanda.
- Una máquina sin ingredientes, bloqueada o esperando salida no cuenta como consumidora activa.
- Una máquina apagada o sin necesidad de trabajar no consume potencia de operación.
- Los consumidores de combustión no dependen de la satisfacción eléctrica.
- Si hay baterías o acumuladores en el futuro, se consideran fuentes/almacenamiento antes de calcular el déficit.

Para la primera versión del sistema eléctrico se recomienda no implementar prioridades de consumidores: el reparto proporcional es más sencillo de entender y balancear. Los consumos de espera (*standby drain*) pueden dejarse en cero inicialmente.

## 12. Simulación a 60 ticks por segundo y rendimiento

Godot ejecuta la física a un ritmo fijo de 60 ticks por segundo por defecto, independiente de la velocidad de renderizado. Un dispositivo que renderiza a 30 FPS no debe hacer que una receta tarde el doble por error; la simulación debe avanzar en tiempo lógico fijo. La documentación de Godot distingue explícitamente los ticks de física de los fotogramas renderizados y advierte que el coste de CPU aumenta con el número de ticks. Referencias:
- https://docs.godotengine.org/en/4.7/tutorials/physics/interpolation/physics_interpolation_introduction.html
- https://docs.godotengine.org/en/stable/tutorials/scripting/idle_and_physics_processing.html
- https://docs.godotengine.org/en/4.7/classes/class_engine.html

Se recomienda un gestor central de simulación con una lista de máquinas activas, en lugar de que cada máquina ejecute lógica costosa en cada fotograma:

- Las máquinas activas actualizan sus contadores de trabajo, energía y emisiones.
- Las máquinas sin combustible, objetivo, materiales o salida disponible entran en reposo.
- Los cambios de combustible, recursos, buffer, conexión o suministro despiertan la máquina correspondiente.
- Los procesos lentos pueden programar su siguiente evento de producción en un tick conocido.
- Las animaciones y efectos visuales se actualizan según el estado lógico, no controlan la producción.

### 12.1 Aritmética y reproducibilidad

Un paso fijo de 60 Hz no garantiza por sí solo que todas las ejecuciones sean deterministas entre plataformas. Para mejorar la reproducibilidad:

- Usar un contador entero de ticks.
- Almacenar energía restante en julios enteros.
- Mantener el progreso en unidades fijas o enteras.
- Ordenar operaciones simultáneas mediante IDs estables de máquina y recurso.
- Realizar las extracciones y transferencias como operaciones atómicas.
- Guardar el progreso parcial, la energía restante y el índice del turno rotativo.
- Utilizar semillas explícitas para cualquier variación aleatoria.

Cifras de referencia para el modelo propuesto:
- 60 ticks/s.
- 150 kW = 150.000 J/s.
- Consumo por tick a 60 Hz = 2.500 J.
- 4 MJ de carbón = 4.000.000 J = 1.600 ticks de funcionamiento.
- 0,25 ítems/s = un producto cada 240 ticks.
- 1.600 / 240 = 6,6667 productos por carbón, con progreso parcial conservado.

La simulación puede mantenerse a 60 ticks nominales, pero el dispositivo tiene que ser capaz de procesar esos ticks. Si el hardware no logra mantener el ritmo, Godot puede acumular retraso o limitar los pasos por fotograma; no debe afirmarse que 60 actualizaciones reales por segundo están garantizadas en cualquier teléfono.

Referencias adicionales:
- https://gafferongames.com/post/fix_your_timestep/

## 13. Integración con los sistemas existentes

La propuesta mantiene la coherencia con las decisiones existentes:

- D-021: el bloque mineral conserva una reserva interna y desaparece al agotarse.
- D-022: buffer de salida y detención si el buffer se llena.
- D-033: madera como combustible inicial; carbón más adelante.
- D-039: el módulo básico del robot puede minar hierro, cobre, carbón y piedra desde el comienzo.
- D-043 a D-045: perforación vertical descendente; puede atravesar roca común y produce piedra y minerales.
- D-047: los recursos profundos no deben quedar revelados por una lectura global de reservas antes de la prospección/encuentro.
- D-050 a D-054: cintas de dos carriles, puertos fijos, buffers compartidos y arbitraje determinista.
- D-064 y D-065: cuadrícula de construcción de 1 m y rotaciones normales de 90 grados.\n- D-066: reparto rotativo justo entre las cuatro columnas.

## 14. Preguntas y parámetros pendientes

No se fijan todavía:
- Altura completa y geometría exterior de la perforadora.
- Si la huella definitiva de construcción será exactamente 2 × 2 celdas.
- Capacidad exacta del depósito de combustible.
- Si puede recibir combustible automáticamente desde un insertador.
- Número de unidades que caben en el buffer de salida.
- Forma y lado exactos del puerto.
- Valor numérico de dureza máxima.
- Tiempos de minería de cada recurso.
- Profundidad máxima de perforación y límites geológicos.
- Cantidad y comportamiento numérico de contaminación.
- Sistema de efectos y consecuencias ambientales de la contaminación.
- Salud/integridad y qué fenómeno puede reducirla.
- Tamaño, velocidad, área y coste de la futura perforadora eléctrica.
- Política de competencia cuando dos perforadoras intenten extraer la misma columna o bloque.
- Política de simulación cuando una fábrica queda lejos del jugador o su región se descarga.

## 15. Pruebas de aceptación recomendadas

La perforadora debe superar, como mínimo, estos escenarios:

1. Extrae piedra de una columna y la transforma en espacio vacío al agotar la reserva.
2. Extrae hierro, cobre y carbón sin perder el tipo de producto.
3. Con cuatro columnas activas, reparte el trabajo equitativamente y conserva el caudal total de 0,25 ítems/s para recursos con tiempo base de 1 s.
4. Si una columna se agota, sigue con las restantes.
5. Si una columna tiene un material demasiado duro, la omite sin intentar extraerlo ni atravesarlo.
6. Solo se detiene por agotamiento cuando no quedan objetivos compatibles en ninguna columna.
7. El progreso parcial se conserva al agotarse una unidad de combustible.
8. La potencia de 150 kW y la energía de 4 MJ producen el rendimiento medio calculado.
9. No consume combustible cuando no puede trabajar o cuando el buffer de salida está lleno.
10. Un puerto bloqueado acumula productos en el buffer y detiene la máquina sin pérdidas.
11. Dos máquinas que coinciden sobre el mismo recurso no duplican ni extraen más reserva de la existente.
12. El guardado/cargado conserva reservas, energía, progreso, producto y turno de columna.
13. La simulación no crea un nodo físico por cada unidad transportada.
14. Una prueba de carga con muchas máquinas inactivas demuestra que el sistema dormido apenas requiere trabajo de CPU.

## 16. Referencias técnicas y de diseño

- Factorio — Burner mining drill: https://wiki.factorio.com/Burner_mining_drill
- Factorio — Mining speed formula: https://wiki.factorio.com/Mining
- Factorio — Fuel energy values: https://wiki.factorio.com/Fuel
- Factorio — Electricity and proportional power distribution: https://wiki.factorio.com/Electricity
- Godot — Resource: https://docs.godotengine.org/en/stable/classes/class_resource.html
- Godot — Physics interpolation and fixed ticks: https://docs.godotengine.org/en/4.7/tutorials/physics/interpolation/physics_interpolation_introduction.html
- Godot — Idle and physics processing: https://docs.godotengine.org/en/stable/tutorials/scripting/idle_and_physics_processing.html
- Godot — Engine physics ticks: https://docs.godotengine.org/en/4.7/classes/class_engine.html
- Glenn Fiedler — Fix Your Timestep: https://gafferongames.com/post/fix_your_timestep/
