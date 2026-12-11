# Arquitectura del sistema logístico — Deepstar Foundry

**Estado:** documento de arquitectura en elaboración.
**Fecha:** 10 de diciembre de 2026.
**Alcance:** visión del sistema logístico previsto para el juego completo. No determina qué elementos pertenecen a una versión concreta.
**Decisiones relacionadas:** D-022, D-048, D-049, D-050, D-051, D-052, D-053, D-069 (nomenclatura canónica).
**Requisitos relacionados:** R-007, R-009.

---

## 1. Objetivo y principios

La logística debe permitir transportar, transferir, dividir, combinar, clasificar y almacenar objetos entre máquinas, almacenes y puntos de producción. Debe funcionar desde una fábrica pequeña y poder escalar a instalaciones industriales extensas sin cambiar sus reglas fundamentales.

Principios:

1. **Movimiento físico y legible:** los objetos se desplazan por cintas y se manipulan con insertadores y dispositivos logísticos visibles.
2. **Direccionalidad explícita:** toda cinta tiene sentido de movimiento; los puertos indican entrada y salida.
3. **Sin pérdida por atascos:** ningún objeto desaparece porque una máquina, cinta, divisor o almacenamiento esté bloqueado.
4. **Presión hacia atrás:** cuando una salida se llena, el bloqueo se propaga al elemento anterior; la producción se detiene cuando su buffer no puede descargar.
5. **Separación de funciones:** cintas transportan; insertadores transfieren entre puntos cercanos; divisores gestionan flujos; máquinas procesan; almacenes retienen.
6. **Escalabilidad:** velocidades, alcances y capacidades podrán evolucionar sin cambiar la semántica básica del transporte.
7. **Persistencia:** los objetos en tránsito, buffers y conexiones deben sobrevivir al guardado, carga y descarga de regiones.
8. **Rendimiento móvil:** la simulación logística no debe requerir un objeto de escena independiente por cada artículo transportado.

## 2. Vocabulario del sistema

Los nombres de categoría de los cinco elementos logísticos están aprobados por D-069. Esta aprobación fija la terminología en español e inglés, pero no cierra por sí sola dimensiones, recetas, velocidades, geometría de puertos ni reglas funcionales que sigan pendientes.

- **Cinta transportadora / Conveyor belt:** ruta direccional que mueve objetos a lo largo de una trayectoria.
- **Segmento de cinta / Belt segment:** pieza construible de una cinta; varios segmentos conectados forman una ruta. Nombre descriptivo de trabajo, pendiente de aprobación formal.
- **Carril / Lane:** una de las dos vías longitudinales independientes que componen cada cinta (D-050 y D-069).
- **Puerto / Port:** punto físico y lógico por el que una máquina o dispositivo acepta o entrega objetos.
- **Insertador / Inserter:** máquina de transferencia de corto alcance, con orientación fija; recoge por detrás y deposita delante. El brazo articulado es su mecanismo, no su nombre de categoría.
- **Insertador a combustión / Burner inserter:** variante de Insertador que dispone de reserva y entrada independiente de combustible (D-049 y D-069).
- **Divisor de cintas / Conveyor splitter:** dispositivo logístico con entradas y salidas que puede dividir, combinar y equilibrar flujos; R-009 conserva los requisitos de filtros y prioridades, mientras las reglas detalladas siguen sujetas a validación.
- **Almacenamiento de salida / Output storage:** expresión recomendada para el jugador. En documentación técnica puede utilizarse «buffer» para describir el inventario interno limitado de una máquina o dispositivo.
- **Bloqueo / Blockage:** condición en la que un objeto no puede avanzar porque el siguiente elemento no admite más objetos o no acepta ese tipo de objeto.
- **Red logística / Logistics network:** conjunto conectado de cintas, insertadores, divisores, puertos y almacenes compatibles.
- **Red eléctrica / Power grid:** red que suministra potencia a máquinas eléctricas; no confundir con la red logística.

## 3. Elementos de la arquitectura

### 3.1 Cintas

Aprobado por D-048: las cintas básicas funcionan continuamente sin electricidad ni combustible.

La arquitectura debe permitir:

- segmentos rectos y curvas;
- cambios de dirección y uniones compatibles;
- variaciones de velocidad entre modelos;
- conexión con divisores;
- transferencia mediante insertadores;
- rutas que suban, bajen o atraviesen obstáculos, según el sistema tridimensional que se defina;
- persistencia de artículos y de su posición en la cinta.

D-050 establece dos carriles independientes por cinta. La velocidad, capacidad lineal, espacio entre objetos, orientación física y reglas detalladas de operación siguen pendientes.

### 3.2 Insertadores

El modelo inicial propuesto en R-007 tiene dirección fija, alcance corto, recoge por detrás y deposita delante.

D-049 establece que los insertadores de combustión tienen:

- reserva interna de combustible;
- entrada de combustible independiente del flujo normal de objetos;
- recarga manual inicial;
- abastecimiento automático posterior desde una cinta dedicada mediante otro insertador;
- consumo únicamente al realizar movimientos de trabajo;
- detención segura al quedarse sin combustible;
- conservación del objeto que tengan sujeto si se interrumpe el trabajo.

Siguen pendientes: alcance, posiciones de recogida y entrega, capacidad de la pinza, velocidad, tipos de objeto aceptados, filtros, combustible aceptado, capacidad de la reserva y consumo por movimiento.

### 3.3 Divisor de cintas

R-009 recoge el requisito funcional aportado por el propietario. El divisor debe poder:

- dividir una cinta de entrada en dos salidas;
- combinar dos cintas de entrada en una salida;
- equilibrar dos entradas/salidas con reparto 1:1;
- filtrar un tipo de artículo hacia una salida y dirigir el resto hacia la otra;
- priorizar una entrada;
- priorizar una salida.

El modelo de referencia es un dispositivo de hasta dos entradas y dos salidas. Factorio documenta que sus divisores distribuyen a partes iguales, permiten unión, conservan los carriles, cambian al flujo disponible cuando una salida se bloquea y ofrecen prioridades de entrada/salida y un filtro. Si un artículo filtrado no puede entrar en su salida asignada, no debe desviarse a una salida incorrecta.

**Reglas candidatas para Deepstar Foundry:**

- El reparto equilibrado será por cantidad de artículos, no por valor ni volumen.
- Si una salida está bloqueada en modo de reparto normal, la salida disponible podrá recibir el flujo.
- En modo filtrado, los artículos que coincidan con el filtro solo podrán usar la salida configurada; si está bloqueada, esperarán y provocarán presión hacia atrás.
- La prioridad de entrada decidirá de qué cinta se alimenta el divisor cuando ambas ofrecen artículos.
- La prioridad de salida intentará utilizar primero la salida elegida y usará la secundaria cuando la primera no pueda aceptar más.
- La interfaz debe impedir configuraciones contradictorias o explicar claramente qué regla tiene precedencia.

Estas reglas candidatas requieren validación y no se consideran decisiones aprobadas por sí mismas.

### 3.4 Máquinas y almacenamientos

D-022 establece buffers internos en máquinas. La arquitectura completa necesita definir interfaces de entrada/salida consistentes para:

- aceptar únicamente materiales válidos;
- tener inventarios separados de entrada, salida y combustible cuando corresponda;
- limitar capacidad y permitir inspección;
- permitir extracción manual o mediante insertadores;
- detenerse de forma comprensible cuando la entrada o salida se bloquea;
- evitar que un insertador retire materiales que la máquina aún necesita.

**Modelo aprobado — D-051: conexión híbrida.** Las máquinas tendrán puertos físicos/lógicos explícitos de entrada y salida para conexión directa de cintas. También podrán recibir y entregar objetos mediante insertadores cuando exista acceso físico y la configuración lo permita. Los dos mecanismos accederán a los mismos buffers lógicos; no crearán inventarios paralelos.

#### 3.4.1 Inventarios lógicos compartidos

La máquina mantiene inventarios lógicos por función, no por método de transferencia:

- **Entrada de materiales:** contiene los ingredientes que acepta la receta activa o las recetas que la máquina puede procesar.
- **Entrada de combustible:** separada del inventario de ingredientes en máquinas de combustión, con las reglas de combustible propias de cada máquina.
- **Salida de productos:** contiene los objetos terminados disponibles para retirar.
- **Salida secundaria/by-products:** solo cuando una receta o máquina genere varios productos y sea necesario distinguirlos.

Un puerto directo y un insertador que acceden a la entrada de materiales interactúan con el mismo inventario de entrada. Lo mismo se aplica a la salida de productos. Cambiar el método de transferencia no duplica, reinicia ni oculta el contenido.

#### 3.4.2 Transferencia directa

- Un puerto de entrada recibe objetos de una cinta conectada y los incorpora al inventario válido si el artículo está aceptado y existe espacio.
- Un puerto de salida coloca en su cinta conectada objetos presentes en el inventario de salida.
- La dirección del puerto es explícita: entrada o salida. No se usarán puertos bidireccionales ambiguos por defecto.
- Los puertos de combustible, cuando existan, estarán identificados y separados de los puertos de ingredientes.
- La conexión directa evita el ciclo de movimiento del brazo y se diseña como una ruta de mayor caudal que un insertador básico; el caudal real queda pendiente de balance.
- Si la cinta se bloquea, no desaparecen los artículos; permanecen en el inventario de salida y, al llenarse, la máquina detiene la producción conforme a D-022.

#### 3.4.3 Transferencia mediante insertadores

- Los insertadores pueden introducir artículos aceptados en el inventario lógico de entrada y retirar productos del inventario lógico de salida.
- Deben respetar filtros, límites de capacidad, materiales admitidos y estados de bloqueo de la máquina.
- Pueden utilizarse para transferencias selectivas, entre cintas, entre almacenes y máquinas, y cuando una conexión directa no resulte conveniente.
- Un insertador no debe recoger materiales de ingredientes que la máquina aún necesita ni retirar un producto que no esté disponible en su salida.
- D-049 sigue rigiendo el combustible y la reserva interna del insertador.

#### 3.4.4 Uso conjunto y conflictos

D-051 permite que ambos métodos accedan a los mismos buffers. No significa que una misma conexión física pueda ser ocupada por una cinta y un insertador al mismo tiempo. El espacio de colocación, los puntos de acceso y las zonas de brazo deberán validarse.

Si varios medios intentan acceder al mismo inventario:
- la transferencia debe ser atómica: un objeto pasa una sola vez de un inventario a otro;
- nunca se puede introducir más de lo que admite la capacidad;
- nunca se puede retirar un artículo reservado o ya retirado por otra transferencia;
- la máquina debe poder mostrar qué puerto o insertador está bloqueado y por qué.

Quedan por definir el arbitraje entre múltiples solicitudes concurrentes (puertos directos y varios insertadores), la prioridad o reparto justo, los límites de caudal y cuándo puede usarse cada lado de una máquina. Se recomienda un arbitraje determinista y justo para evitar que un origen monopolice el buffer, pero esta regla aún requiere especificación.

#### 3.4.5 Referentes y diferencias

Factorio utiliza insertadores para transferir artículos entre cintas, máquinas y almacenamientos. Su documentación describe límites de inserción en los inventarios de máquinas para evitar sobrellenado y preservar el flujo a otros destinos. Satisfactory utiliza puertos directos: las cintas empujan objetos al inventario de entrada y extraen del de salida; el flujo se detiene cuando el destino no acepta artículos o está lleno. Deepstar Foundry combina ambos enfoques, con buffers lógicos compartidos y reglas de transferencia comunes.

Referencias:
- Factorio — Inserters: https://wiki.factorio.com/Inserters
- Satisfactory — Conveyor Belts: https://satisfactory.wiki.gg/wiki/Belts
- Satisfactory — Production line: https://satisfactory.wiki.gg/wiki/Production_line


## 4. Conexiones físicas y colocación

D-051 aprueba la arquitectura híbrida y D-052 cierra R-011: los puertos directos son fijos y específicos por máquina. Las alternativas históricas se conservan a continuación como registro de diseño, pero ya no están abiertas.

### 4.1 Geometría de puertos — decisión D-052 (R-011 cerrada)

**A. Puertos fijos y específicos por máquina**
- Cada familia de máquinas define posiciones de entrada y salida en su huella física.
- Los puertos tienen dirección y función explícitas: entrada de materiales, salida de producto, combustible u otra función justificada.
- Las cintas se conectan mediante puntos de ajuste (snap) a esos puertos; la orientación de la máquina rota el conjunto de puertos.
- La interfaz muestra de forma persistente dónde están los puertos y si aceptan o entregan objetos.
- Los insertadores pueden utilizar zonas de acceso físico distintas siempre que no colisionen con cintas u otros elementos.

Ventajas: lectura clara, detección de conexiones incorrectas, coherencia con D-051 y menos ambigüedad para controles táctiles. Inconvenientes: reduce la libertad de conectar cualquier cara y exige diseñar los puertos de cada modelo de máquina.

**B. Cualquier lado compatible**
- La cinta puede conectarse a una cara libre de la máquina según su dirección.
- La dirección del movimiento determina si el lado funciona como entrada o salida, siempre que la máquina acepte esa operación.

Ventajas: gran flexibilidad y pocas restricciones de colocación. Inconvenientes: puede volver ambiguo el significado de cada lado, sobre todo cuando una máquina necesita separar materiales, productos y combustible; también complica mostrar al jugador qué materiales admite cada punto.

**C. Conectores modulares colocables**
- El jugador fabrica y coloca conectores o adaptadores en las caras de la máquina.
- Los conectores definen la función y orientación del puerto.

Ventajas: personalización y extensibilidad. Inconvenientes: añade piezas, recetas, costes y pasos de colocación a una infraestructura que ya tiene cintas, insertadores y divisores.

**Decisión aprobada — D-052: A.** Los puertos están definidos por el diseño de cada máquina; son posiciones fijas y visibles con funciones y direcciones explícitas. Cada modelo de máquina tendrá su propio patrón de puertos, y la rotación de la máquina rotará también ese patrón. Las cintas solo podrán encajar en puertos compatibles. No se añadirán conectores modulares para habilitar puertos ni se aceptarán conexiones de cinta en cualquier cara libre por defecto. Los insertadores mantienen flexibilidad mediante zonas de acceso a los buffers que no necesitan coincidir con los puertos de cinta.

Quedan abiertos el número de puertos de cada máquina, la posición exacta de cada puerto, las dimensiones/tolerancias de ajuste y la capacidad del puerto. La relación con los dos carriles quedó resuelta en D-053.

Como precedente, Satisfactory emplea puertos integrados con indicadores visuales diferentes para entradas y salidas; sus guías advierten que una conexión entre dos puertos del mismo tipo produce errores. Mindustry muestra un sistema más flexible donde la dirección de la cinta y la capacidad del bloque vecino determinan si un artículo puede entrar o salir. Deepstar Foundry debería priorizar la legibilidad explícita del primer modelo y mantener la flexibilidad en los insertadores.

Referencias:
- Satisfactory — Conveyor ports and belt connections: https://satisfactory.wiki.gg/wiki/Belts
- Satisfactory — Tutorial / How to play (port indicators and alignment): https://satisfactory.wiki.gg/wiki/Guide
- Mindustry — Conveyor and building input/output behavior: https://mindustryv4.github.io/wiki/Beginner%20Tutorials/Basics/


**Consecuencias de D-052 para construcción y lectura:** el modo de colocación debe mostrar los puertos de entrada y salida de la máquina antes de construir; al rotar la máquina, el indicador debe rotar con ella. La cinta solo debe permitir el ajuste a un puerto compatible, sin conexiones falsas o silenciosas. El modo de construcción deberá mostrar una previsualización clara del punto de unión y del sentido del flujo.

### 4.2 Relación entre los dos carriles y un puerto de máquina — decisión D-053 (R-012 cerrada)

**Decisión aprobada:** cada puerto fijo de una máquina representa la cinta completa de dos carriles (D-050, D-052). Los dos carriles pueden transferir artículos al mismo inventario lógico asociado al puerto.

Reglas derivadas:
- El puerto es una sola conexión física compatible con el ancho completo de la cinta; no requiere dos conectores independientes.
- Ambos carriles pueden transportar materiales distintos o el mismo material.
- Cuando los artículos atraviesan el puerto hacia una máquina, cada uno conserva su identidad de tipo y cantidad, pero deja de conservar su identidad de carril dentro del inventario y del proceso de la máquina.
- La receta y la máquina aceptan o rechazan objetos por tipo de material, no por el carril del que procedían.
- En salida, el puerto utiliza la cinta completa y puede colocar los productos disponibles en cualquiera de sus dos carriles. El arbitraje rotativo inteligente y el tratamiento de un carril vacío o bloqueado quedan definidos por D-054.
- Los divisores e insertadores siguen siendo los instrumentos para separar o dirigir materiales antes de que entren a la máquina, o después de que salgan de ella.
- La transferencia mantiene las garantías de D-051: operación atómica, sin duplicar, perder o sobrepasar capacidad.

**Alternativas descartadas:** no se necesita una conexión independiente por carril ni un modo configurable de puerto. La arquitectura física queda más sencilla y el control de materiales permanece en la red logística.

Quedan abiertos el caudal máximo del puerto, la cantidad de artículos que podrá transferir en cada intervalo y cómo se coordinará ese límite con las velocidades de cinta. La equidad entre carriles y el salto temporal de carriles vacíos o bloqueados ya están definidos por D-054; estos detalles de capacidad no reabren D-053 ni D-054.

### 4.3 Arbitraje rotativo de los dos carriles — decisión D-054

**Decisión aprobada:** los puertos de máquina utilizan arbitraje rotativo inteligente (*round-robin*) entre los dos carriles de la cinta conectada, tanto en entrada como en salida.

Reglas:
- Si ambos carriles pueden transferir, las oportunidades se alternan de forma justa.
- Si el carril al que le correspondería la siguiente oportunidad está vacío o no puede transferir por un bloqueo local, se omite temporalmente y se intenta el otro. Un carril bloqueado no debe paralizar al carril disponible.
- Si ninguno puede transferir, el puerto se detiene y conserva todos los artículos en su ubicación/inventario.
- Cada movimiento es atómico: un artículo cambia de inventario una sola vez; nunca se duplica, desaparece ni excede la capacidad del destino.
- La misma política de equidad se aplica al retirar productos del inventario de salida y colocarlos en los dos carriles. La máquina no conserva la identidad del carril de procedencia, conforme a D-053.
- Si el caudal permite varias transferencias durante un intervalo de simulación, el puerto puede atender ambos carriles en ese intervalo; *round-robin* define el orden justo, no impone un límite artificial de un artículo por intervalo.
- El estado mínimo necesario para mantener el turno siguiente debe ser determinista y persistir al guardar/cargar.

Esta decisión resuelve la selección entre los dos carriles de un mismo puerto. **No resuelve** la competencia entre varios puertos directos y uno o más insertadores que acceden al mismo buffer; ese arbitraje compartido sigue abierto bajo D-051. Tampoco fija velocidades, caudales, tamaños de lote ni tiempos de simulación.

## 5. Transporte tridimensional

El mundo de Deepstar Foundry es voxel y excavable. La logística completa debe contemplar cómo mover objetos no solo horizontalmente, sino también entre alturas y a través de terreno.

Sistemas que deben evaluarse:

- cintas de superficie;
- rampas o tramos inclinados;
- elevadores verticales;
- cintas subterráneas con entrada y salida;
- cruces sin conexión entre flujos;
- soportes y estructuras cuando el terreno no proporcione apoyo.

No está decidido qué sistemas se incluyen en la arquitectura final. El transporte subterráneo es especialmente relevante para fábricas excavadas, pero debe evaluarse junto al coste de excavación y a la lectura visual en primera persona.

## 6. Dos carriles independientes y transporte mixto — decisión D-050

**Decisión aprobada:** cada cinta transportadora de Deepstar Foundry tendrá dos carriles longitudinales independientes. La selección B fue confirmada por el propietario el 10 de diciembre de 2026 y se registra como D-050.

El alcance aprobado establece:

- cada segmento de cinta dispone de dos carriles;
- cada carril puede transportar artículos del mismo tipo o de tipos distintos;
- se pueden usar ambos carriles para aumentar el caudal de un material;
- se puede transportar más de un material por una misma cinta;
- divisores, insertadores y conexiones deberán considerar los dos carriles;
- un carril no se considera una cinta física separada: ambos forman parte de la misma pieza logística y comparten su infraestructura.

**Consecuencias que sí se derivan de D-050:** la arquitectura debe identificar a qué carril pertenece cada artículo; la ocupación de un carril no debe confundirse con la del otro; y las herramientas de clasificación tendrán que poder operar con flujos que llegan por cualquiera de los dos carriles.

**Detalles que siguen abiertos y no deben darse por decididos:**

- velocidad, capacidad máxima, espaciado y reglas de adelantamiento;
- orientación física estable de los carriles (izquierdo/derecho respecto al sentido de avance);
- si un artículo conserva siempre su carril al atravesar curvas, pendientes, uniones y divisores;
- cómo puede un insertador elegir el carril de depósito y si puede recoger desde uno específico;
- cómo se computará el equilibrio 1:1 de un divisor cuando ambos carriles transporten materiales distintos;
- si un divisor filtra por tipo de artículo, por carril o por ambas condiciones;
- cómo se comportan los carriles cuando solo uno tiene artículos o cuando una salida está bloqueada.

Factorio sirve como precedente de transporte por dos carriles y de conservación de la identidad del carril a través de ciertos divisores; también muestra que los insertadores pueden desequilibrar la distribución. No se copiarán sus reglas sin evaluar su claridad y coste de simulación en Deepstar Foundry. Satisfactory aporta el contrapunto de flujo único por cinta y conexiones directas a máquinas.

La elección D-050 está cerrada. La semántica detallada de las operaciones sobre carriles continúa en diseño.

## 7. Bloqueos, capacidad y conservación de artículos

Reglas candidatas:

- Si una cinta no está conectada a una salida válida, los artículos llegan al extremo y se detienen; no desaparecen.
- Si una máquina no acepta un tipo de artículo, el insertador no debe introducirlo.
- Si el inventario destino está lleno, el insertador no debe retirar más objetos de los que puede entregar.
- Si el divisor no puede enviar un artículo por la salida válida, debe detener ese artículo y permitir que el bloqueo se propague.
- Si el buffer de salida de una máquina se llena, la máquina se detiene y comunica el motivo.
- Si un insertador pierde combustible mientras tiene un objeto sujeto, conserva ese objeto.
- Los artículos transportados nunca deben duplicarse, desaparecer ni cambiar de tipo durante una unión, separación, guardado o carga.

Se deberá definir si cintas y divisores tienen buffers internos y, en su caso, sus capacidades. Los buffers deben ser explícitos, limitados y visibles para que no oculten grandes cantidades de objetos.

## 8. Progresión y extensibilidad del sistema completo

Sin decidir aún qué versión incorpora cada elemento, la arquitectura debe contemplar:

- varias velocidades de cintas;
- insertadores más rápidos, de mayor alcance y/o mayor capacidad;
- filtros y configuraciones de transferencia;
- divisores, unificadores y equilibradores;
- cintas inclinadas, elevadores y túneles subterráneos;
- almacenes de diferentes capacidades;
- sistemas de transporte para recursos especiales y fluidos, si se incorporan al juego completo;
- supervisión y gestión desde el mapa estratégico cuando el escáner lo permita.

La selección de versiones se hará después de definir las interacciones de estos sistemas. No se deben implementar versiones tempranas que hagan imposible ampliar o sustituir un componente sin romper las reglas del sistema.

## 9. Requisitos técnicos para Android

La simulación debe ser independiente del detalle visual de cada artículo.

Recomendaciones técnicas pendientes de validar mediante prototipo:

- representar las rutas como una red de segmentos y conexiones;
- guardar artículos como datos compactos (tipo, posición a lo largo del segmento, carril si aplica y estado);
- actualizar solo segmentos activos o con movimiento/cambios;
- procesar divisores de forma determinista;
- evitar crear un objeto de física individual para cada artículo transportado;
- separar simulación logística de animación/renderizado;
- serializar los artículos en tránsito y los buffers;
- probar líneas largas, muchas uniones, múltiples divisores y atascos;
- medir rendimiento en un dispositivo Android objetivo antes de fijar capacidades máximas.

No se ha elegido motor gráfico ni arquitectura de implementación definitiva.

## 10. Pruebas de aceptación futuras

La arquitectura deberá superar, como mínimo, estas pruebas:

1. Una cinta mueve artículos en sus dos carriles y se detiene si el destino está bloqueado.
2. Un insertador recoge y deposita artículos correctamente con orientación fija.
3. Un insertador sin combustible se detiene sin perder el objeto que lleva.
4. Un divisor reparte artículos en proporción 1:1 cuando ambas salidas aceptan flujo.
5. Un divisor continúa usando una salida libre cuando la otra está bloqueada en modo no filtrado.
6. Un divisor con filtro nunca envía el artículo filtrado a la salida incorrecta.
7. Prioridades de entrada y salida producen el comportamiento configurado.
8. Los objetos sobreviven a un guardado/carga en mitad de una cinta.
9. Una máquina se detiene cuando su buffer se llena y reanuda cuando puede descargar.
10. Una fábrica con muchas cintas, insertadores y divisores mantiene un rendimiento aceptable en Android.
11. Una máquina recibe artículos por un puerto directo y por un insertador en el mismo buffer lógico sin duplicar, perder ni exceder la capacidad.
12. Un puerto directo y varios insertadores compiten por el mismo buffer mediante una regla de arbitraje determinista y verificable.
13. Los puertos incompatibles rechazan artículos sin destruirlos y señalizan el motivo del bloqueo.
14. Al rotar una máquina, todos sus puertos fijos rotan con ella; la previsualización y la conexión construida coinciden y solo aceptan cintas en los puertos compatibles.
15. Un único puerto fijo conectado a una cinta de dos carriles (D-053) admite artículos de ambos carriles en el mismo inventario lógico; cada artículo conserva tipo y cantidad, pero no la identidad del carril, y los productos de salida pueden circular por cualquiera de los dos carriles.

## 11. Decisiones abiertas prioritarias

- Arbitraje entre transferencias simultáneas por puertos directos e insertadores, geometría de acceso y límites de caudal según D-051.
- Número, posición exacta y dimensiones de los puertos fijos específicos por máquina (D-052).
- Caudal, capacidad y agrupación temporal de las transferencias en puertos de dos carriles, manteniendo el arbitraje rotativo inteligente aprobado en D-054.
- Retícula, dimensiones y geometría física de conexiones.
- Alcance, capacidad, lado de recogida y entrega de insertadores, y selección del carril de origen/destino.
- Número de puertos, huella y reglas combinadas de filtros/prioridades del divisor, incluyendo la interacción con los dos carriles aprobados en D-050.
- Semántica exacta de bloqueo, buffers y presión hacia atrás.
- Transporte vertical, inclinado y subterráneo.
- Velocidades, capacidades y progresión de versiones de cintas.
- Interfaz y visualización de flujos desde primera persona y mapa estratégico.

## 12. Referencias estudiadas

- Factorio Wiki — Belt transport system: https://wiki.factorio.com/Transport_network
- Factorio Wiki — Inserters: https://wiki.factorio.com/inserters
- Factorio Wiki — Splitters: https://wiki.factorio.com/Splitters
- Satisfactory Wiki — Conveyor Belts: https://satisfactory.wiki.gg/wiki/Belts
- Satisfactory Wiki — Conveyor Splitter: https://satisfactory.wiki.gg/wiki/Conveyor_Splitter
- Satisfactory Wiki — Conveyor Merger: https://satisfactory.wiki.gg/wiki/Conveyor_Merger

---

**Estado del documento:** arquitectura inicial consolidada para revisión. Los elementos etiquetados como decisiones aprobadas conservan sus identificadores originales; las recomendaciones y alternativas no se consideran decisiones del propietario hasta su confirmación.
