# Arquitectura del sistema logístico — Deepstar Foundry

**Estado:** documento de arquitectura en elaboración.
**Fecha:** 10 de diciembre de 2026.
**Alcance:** visión del sistema logístico previsto para el juego completo. No determina qué elementos pertenecen a una versión concreta.
**Decisiones relacionadas:** D-022, D-048, D-049.
**Requisitos relacionados:** R-007, R-009, R-010.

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

- **Cinta transportadora:** ruta direccional que mueve artículos a lo largo de una trayectoria.
- **Segmento:** pieza construible de una cinta; varios segmentos conectados forman una ruta.
- **Carril:** una de las vías longitudinales disponibles dentro de una cinta, si se aprueba el modelo de dos carriles.
- **Puerto:** punto físico y lógico por el que una máquina o dispositivo acepta o entrega artículos.
- **Insertador:** brazo de transferencia de corto alcance, con orientación fija; recoge por detrás y deposita delante.
- **Divisor:** dispositivo logístico con entradas y salidas que divide, combina, equilibra, filtra o prioriza flujos.
- **Buffer:** almacenamiento interno limitado de una máquina o dispositivo.
- **Bloqueo:** condición en la que un objeto no puede avanzar porque el siguiente elemento no admite más artículos o no acepta ese tipo de objeto.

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

La velocidad, capacidad lineal, espacio entre objetos y número de carriles aún no están fijados.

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

**Punto de arquitectura pendiente:** decidir si las cintas se conectan directamente a puertos de máquinas, si los insertadores son obligatorios para toda transferencia, o si se permite un modelo híbrido con puertos directos y acceso por insertador. Factorio utiliza insertadores entre cintas e inventarios; Satisfactory conecta cintas directamente a puertos de máquinas. No se ha elegido todavía el modelo de Deepstar Foundry.

## 4. Conexiones físicas y colocación

La red debe ser construible en primera persona y también comprensible desde el mapa estratégico conforme evolucione el escáner.

Requisitos de legibilidad:

- las entradas y salidas deben tener flechas y señales visuales inequívocas;
- la orientación del insertador y del divisor debe ser visible antes de confirmar la colocación;
- los puertos incompatibles no deben conectarse silenciosamente;
- el jugador debe poder ver qué segmento está conectado a qué puerto;
- los bloqueos deben señalarse en el elemento que los causa y propagarse visualmente hacia atrás;
- los objetos deben permanecer visibles en las cintas para hacer comprensible el flujo.

Queda por decidir la retícula de colocación, dimensiones y huella de las cintas, tolerancias de conexión, conexión automática frente a conexión manual, y reglas para pendientes, curvas y cruces.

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

## 6. Carriles y transporte mixto

R-010 abre la decisión entre cintas de un carril y cintas de dos carriles.

**Alternativa de un carril:**
- una única fila de artículos;
- cada material comparte la misma ruta;
- requiere más líneas paralelas para transportar flujos diferentes;
- simplifica la selección, el equilibrio y la simulación.

**Alternativa de dos carriles:**
- dos vías longitudinales independientes;
- permite transportar el mismo material por ambas o dos materiales distintos en una cinta;
- los divisores y filtros pueden separar flujos mezclados;
- aumenta la capacidad potencial sin duplicar todo el trazado;
- exige definir colocación por carril, equilibrio, preservación de carril al pasar por divisores y cómo los insertadores eligen dónde depositar.

Factorio usa dos carriles por cinta, permite transportar dos materiales distintos y mantener la identidad del carril al atravesar un divisor. También advierte que los insertadores pueden desequilibrar el flujo entre carriles. Satisfactory presenta un flujo único por cinta y resuelve la clasificación con líneas y divisores.

**Recomendación provisional:** dos carriles, porque el sistema de Deepstar Foundry ya prevé cintas mixtas, divisores con filtros y prioridades, y cadenas de clasificación de piedra, hierro y cobre. La recomendación queda pendiente de aprobación del propietario.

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

1. Una cinta mueve artículos en su dirección y se detiene si el destino está bloqueado.
2. Un insertador recoge y deposita artículos correctamente con orientación fija.
3. Un insertador sin combustible se detiene sin perder el objeto que lleva.
4. Un divisor reparte artículos en proporción 1:1 cuando ambas salidas aceptan flujo.
5. Un divisor continúa usando una salida libre cuando la otra está bloqueada en modo no filtrado.
6. Un divisor con filtro nunca envía el artículo filtrado a la salida incorrecta.
7. Prioridades de entrada y salida producen el comportamiento configurado.
8. Los objetos sobreviven a un guardado/carga en mitad de una cinta.
9. Una máquina se detiene cuando su buffer se llena y reanuda cuando puede descargar.
10. Una fábrica con muchas cintas, insertadores y divisores mantiene un rendimiento aceptable en Android.

## 11. Decisiones abiertas prioritarias

- R-010: uno o dos carriles por cinta.
- Conexión directa de cintas a máquinas frente a transferencia obligatoria mediante insertadores.
- Retícula, dimensiones y geometría física de conexiones.
- Alcance, capacidad, lado de recogida y entrega de insertadores.
- Número de puertos, huella y reglas combinadas de filtros/prioridades del divisor.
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
