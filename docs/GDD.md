# Deepstar Foundry — Game Design Document

> **Versión:** 0.8.0  
> **Estado:** Documento fundacional en desarrollo  
> **Plataforma de lanzamiento:** Android  
> **Nombre del proyecto:** Deepstar Foundry  
> **Última actualización:** 10 de diciembre de 2026

## 1. Visión del juego

**Deepstar Foundry** es un juego de exploración, construcción voxel y automatización industrial en primera persona. El jugador comienza explorando y trabajando manualmente en un mundo tridimensional modificable; descubre recursos, construye instalaciones, investiga tecnologías y desarrolla una infraestructura industrial cada vez más compleja.

Una tecnología construida por el propio jugador —el **escáner**— abre progresivamente una segunda forma de interactuar con el mismo mundo: un mapa con perspectiva estratégica que evoluciona desde la observación hasta la gestión y, finalmente, la construcción y el control remoto de instalaciones.

La experiencia se inspira en la libertad de exploración y construcción de Minecraft y en la profundidad logística e industrial de Factorio, pero debe desarrollar reglas, identidad, progresión y soluciones propias. Estas referencias describen aspiraciones de diseño; no son especificaciones para copiar sistemas o contenido.

## 2. Fantasía y experiencia del jugador

El jugador pasa de ser una persona que explora, extrae y fabrica manualmente a convertirse en el ingeniero que diseña, conecta y administra una infraestructura industrial capaz de transformar el planeta.

La experiencia debe combinar:
- La cercanía e inmersión de recorrer el mundo en primera persona.
- La satisfacción de modificar el terreno y construir en él.
- La planificación espacial y logística de una fábrica.
- La progresión mediante descubrimientos, investigación y nuevas capacidades.
- La posibilidad de seguir jugando después de completar los objetivos finales.

## 3. Pilares de diseño

1. **Un mismo mundo, dos escalas de interacción.** La vista en primera persona y el mapa estratégico representan el mismo estado del mundo y de sus instalaciones.
2. **Automatización con profundidad.** Las cadenas de producción y logística deben permitir que el jugador construya sistemas interconectados; su complejidad concreta se definirá mediante diseño y pruebas.
3. **Construcción y exploración voxel.** El terreno es tridimensional y modificable. La construcción debe sentirse integrada en el mundo.
4. **Progresión significativa.** La tecnología amplía lo que el jugador puede hacer; el escáner es un ejemplo central de esa progresión.
5. **Identidad propia.** Las reglas del juego se decidirán para Deepstar Foundry. No se añadirán mecánicas solo porque sean habituales en el género.
6. **Diseño Android desde el principio.** Los controles, la interfaz, el rendimiento, el consumo energético y la memoria se consideran requisitos de diseño iniciales, no una adaptación tardía.
7. **Continuidad del mundo.** Los logros finales no bloquean la partida ni impiden continuar construyendo y explorando.

## 4. Género, cámara y plataforma

- **Género provisional:** exploración, construcción voxel, automatización y gestión industrial.
- **Cámara principal:** primera persona.
- **Vista estratégica:** mapa con perspectiva superior, accesible mediante el escáner.
- **Plataforma de lanzamiento definida:** Android.
- **Otras plataformas:** no forman parte del objetivo de lanzamiento definido actualmente.

Que Android sea la única plataforma objetivo no limita la ambición creativa. Sí exige que la tecnología se diseñe y mida teniendo en cuenta las limitaciones reales de CPU, GPU, memoria, temperatura, batería y controles táctiles.

## 5. El escáner y el mapa

### 5.1 Concepto aprobado

El escáner es una tecnología construida por el jugador y conectada al mapa. Sus capacidades se desbloquean progresivamente. La dirección aprobada es la opción **D**: comenzar con funciones limitadas y evolucionar hasta habilitar las capacidades avanzadas.

### 5.2 Evolución conceptual propuesta

La siguiente secuencia es una propuesta de diseño que todavía debe concretarse:
1. **Descubrimiento:** revelar información del entorno dentro de un alcance determinado.
2. **Lectura:** consultar terreno, recursos e instalaciones conocidas.
3. **Supervisión:** inspeccionar máquinas, estados y datos de producción.
4. **Gestión:** administrar determinados elementos y sistemas desde el mapa.
5. **Planificación y control remoto:** diseñar o ejecutar construcciones y órdenes a distancia, sujeto a alcance, cobertura o mejoras que definiremos.

No se consideran aprobados todavía los detalles de cobertura, costes, alcance, interfaz, restricciones ni árbol tecnológico.

### 5.3 Regla de consistencia

La vista estratégica no debe ser un segundo mundo independiente. Debe consultar y modificar, cuando esté desbloqueado, los mismos datos persistentes que utiliza la experiencia en primera persona. Una máquina debe mantener su estado y producción independientemente de la cámara activa.

## 6. Mundo y planeta

### 6.1 Mundo jugable

El jugador comienza en un planeta con un terreno tridimensional voxel que puede explorar y modificar. La representación jugable desde la superficie y el subsuelo no necesita utilizar una geometría esférica completa.

#### Escala base del voxel — decisión aprobada

El propietario ha aprobado el modelo B: cada bloque completo del **terreno** representa un cubo de **1 × 1 × 1 metro (1 m³)**, mientras que las máquinas y objetos pueden tener dimensiones propias, incluidas dimensiones submétricas.

Distinguimos tres conceptos:
- **Voxel del terreno:** cubo de un metro que se excava, coloca o modifica.
- **Cuadrícula de construcción:** referencia para ubicar y alinear instalaciones; sus reglas precisas todavía deben definirse.
- **Geometría de los objetos:** máquinas, cintas, tuberías, puertas, cables y accesorios pueden medir menos de un metro y no necesitan llenar un bloque completo.

Esta decisión conserva una escala clara para el terreno sin obligar a que toda la maquinaria tenga proporciones cúbicas. No significa que todos los objetos tengan colocación libre: las reglas de anclaje, alineación, colisión y ocupación se definirán aparte.

El metro es la resolución base del terreno; no impide que los modelos, componentes, efectos y detalles visuales utilicen geometría más fina.

### 6.2 Representación desde el espacio

Al salir al espacio, el planeta debe poder verse como un cuerpo esférico. La representación exterior y el mundo jugable deben pertenecer al mismo planeta y compartir una identidad y datos coherentes —por ejemplo, semilla, regiones, biomas, recursos, exploración y cambios relevantes— aunque no tengan que ser una única malla geométrica.

Esta es una dirección conceptual aprobada por el propietario; la solución técnica concreta queda pendiente de investigación y prototipado.

### 6.3 Profundidades

La exploración debe poder avanzar bajo la superficie hasta alcanzar el centro del planeta. La organización de capas, biomas, recursos, peligros, temperatura y reglas geológicas está pendiente de diseño.

### 6.4 Sistema solar futuro

A futuro, el universo podrá ampliarse con un sistema solar y otros planetas. Cada planeta podrá tener una identidad, recursos y regiones jugables propias.

El sistema solar **no es un requisito para la versión 1.0.0**. La arquitectura debe evitar bloquear esa ampliación futura, pero no se debe desarrollar contenido planetario adicional antes de completar el alcance comprometido para 1.0.0, salvo que una decisión técnica imprescindible lo justifique.

## 7. Progresión y ciclo principal

### 7.1 Modelo de progresión elegido

El propietario ha elegido el modelo **híbrido (C)**: la exploración y la capacidad industrial deben impulsar conjuntamente la progresión.

- La exploración proporciona descubrimientos, información, muestras, lugares de interés o fenómenos que no se obtienen simplemente permaneciendo en la fábrica.
- La industria produce los materiales, equipos y componentes necesarios para analizar y aprovechar esos descubrimientos.
- La investigación combina ambos para desbloquear capacidades, máquinas y nuevas posibilidades de exploración.

No todas las tecnologías tendrán que seguir la misma receta o estructura de requisitos. Los requisitos deberán tener una razón comprensible y evitar tareas repetitivas artificiales.

### 7.2 Ciclo de juego de alto nivel

Explorar → descubrir → extraer → procesar y fabricar → construir → automatizar → investigar → ampliar capacidades → explorar más lejos o más profundo → repetir a mayor escala.

Este ciclo es el modelo principal aprobado; los recursos, recetas, cantidades, tiempos, tutorial y misiones todavía deben diseñarse y probarse.

### 7.4 Distribución y extracción de minerales

El propietario ha aprobado el modelo combinado (D-018):

- Los minerales aparecen físicamente en el terreno voxel como bloques y vetas.
- El jugador puede excavar y recoger mineral manualmente.
- Las concentraciones adecuadas pueden explotarse mediante maquinaria industrial.
- La extracción manual y la industrial son etapas conectadas de una misma economía de recursos, no sistemas separados.
- El escáner podrá ayudar a localizar y analizar vetas conocidas, y a planificar futuras instalaciones mineras.

La intención de diseño es que la minería manual permita explorar, obtener materiales iniciales y recoger muestras; la maquinaria permitirá mantener una producción continua y ampliar la escala industrial.

Siguen pendientes las reglas de agotamiento y tamaño de reservas, las tasas de extracción, la pureza, las reglas de colocación y los límites de excavación. La estrategia de excavación física por etapas está aprobada, pero su rendimiento en Android debe validarse mediante prototipos. La decisión D-018 no implica todavía que una máquina deba excavar automáticamente cada bloque de forma individual.

### 7.3 Progresión tecnológica

La investigación debe desbloquear capacidades, equipos, máquinas y mejoras que amplíen las opciones del jugador. El árbol tecnológico, sus recursos y sus requisitos están pendientes de diseño.

El escáner debe integrarse en esta progresión y convertirse gradualmente en una herramienta de conocimiento, supervisión, gestión y control.

### 7.4 Modelo combinado de minerales — decisión aprobada

El propietario ha elegido la opción C (D-018) y ha aclarado la relación entre la veta voxel y la gran reserva de recursos:

- **Representación física:** los minerales aparecen como bloques voxel que forman vetas o agrupaciones dentro de la roca.
- **Extracción manual:** al romper un bloque mineral, el jugador obtiene una o varias unidades de mineral en bruto. El rendimiento puede variar según el tipo de mineral y otras reglas de juego que todavía no se han definido.
- **Reserva a escala de veta:** una veta completa representa una concentración mucho mayor de recursos, no simplemente un único objeto por bloque. Puede almacenar una reserva agregada grande que permita operaciones industriales prolongadas.
- **Extracción industrial:** las máquinas extraen recursos de la veta o zona mineral a una tasa de producción; la reserva disminuye conforme se extrae.
- **Dos escalas de cantidad:** el inventario puede manejar piezas o unidades discretas, mientras que las reservas y el rendimiento de grandes explotaciones se presentan de forma agregada.
- **Excavación industrial (D-020):** las máquinas mineras modifican físicamente el terreno voxel por etapas. Las operaciones se agrupan para limitar la frecuencia de actualización de mallas y colisiones; el diseño debe conservar un avance visible de la excavación.

En Minecraft, los bloques minerales pueden producir cantidades diferentes al romperse: por ejemplo, el mineral de hierro entrega una unidad de hierro en bruto, mientras que el cobre y el lapislázuli pueden entregar varias unidades. En Factorio, los parches almacenan cantidades de recurso por terreno y las perforadoras producen unidades a una tasa determinada; el modelo no equivale necesariamente a toneladas físicas reales.

Para Deepstar Foundry queda pendiente decidir si las reservas agregadas se expresan en unidades abstractas, kilogramos o toneladas dentro de la interfaz. No se fijan todavía cantidades, tasas, pureza ni agotamiento definitivo.

#### Reserva por bloque y agotamiento permanente — decisión aprobada (D-021)

Cada bloque mineral tiene una reserva interna de recursos. La cifra de 100 unidades por bloque se ha utilizado como ejemplo conceptual, pero no es un valor de balance aprobado.

- **Extracción manual:** el jugador extrae recursos por ciclos o lotes mientras mantiene la acción de minería. No se exige que cada toque extraiga exactamente una unidad.
- **Extracción industrial:** las perforadoras y máquinas mineras trabajan continuamente y extraen a una tasa superior, pudiendo procesar bloques sucesivos o varios bloques según su diseño.
- **Agotamiento:** cuando la reserva interna de un bloque llega a cero, el bloque mineral desaparece y deja espacio excavado (aire). No se convierte automáticamente en roca normal.
- **Permanencia:** un bloque mineral agotado no reaparece ni regenera su reserva. La modificación se conserva al guardar y cargar la partida, y cuando la región del mundo se descarga y vuelve a cargarse.
- **Veta:** la reserva agregada de una veta es la suma de las reservas de sus bloques; al agotarse los bloques, disminuye la reserva disponible de la veta.

El diseño exacto de la apariencia de desgaste, las unidades de reserva, el rendimiento de cada herramienta y las tasas de extracción se definirá mediante balance y pruebas. El sistema debe evitar que la minería manual se convierta en una sucesión excesiva de golpes repetitivos.

Fuentes de referencia:
- Minecraft — https://minecraft.wiki/w/Ores
- Minecraft — https://minecraft.wiki/w/Iron_vein
- Factorio — https://wiki.factorio.com/Mining

## 8. Objetivos finales de la versión 1.0.0

La versión 1.0.0 debe incluir dos rutas finales:

### 8.1 Ruta espacial: lanzar un cohete

El jugador desarrolla la infraestructura y tecnología necesarias para construir y lanzar un cohete al espacio.

Los requisitos, etapas de fabricación, escala del cohete, secuencia de lanzamiento y contenido posterior están pendientes de diseño.

### 8.2 Ruta subterránea: alcanzar el núcleo

El jugador desarrolla la tecnología y la infraestructura necesarias para atravesar las profundidades y llegar al centro del planeta.

Las capas, obstáculos, recursos, maquinaria y condiciones específicas están pendientes de diseño.

### 8.3 Finales independientes y continuación

- Cada ruta final debe poder completarse independientemente.
- El jugador puede completar una ruta y continuar la misma partida.
- El jugador puede completar la otra ruta después.
- Completar ambos objetivos también debe ser posible.
- Los finales no deben borrar el mundo ni bloquear la construcción, exploración o automatización posterior.

La estructura narrativa, las escenas y las recompensas por completar una o ambas rutas se definirán más adelante.

## 9. Alcance y criterio de la versión 1.0.0

La versión 1.0.0 debe ser un juego completo, no solamente una demostración técnica. Como mínimo, el alcance funcional deberá cubrir:
- Inicio y progresión jugable coherentes.
- Exploración y modificación del terreno.
- Construcción.
- Recolección, procesamiento y fabricación.
- Automatización industrial y logística.
- Investigación y progresión tecnológica.
- Escáner y mapa con evolución funcional.
- Guardado y carga persistentes.
- Ruta de lanzamiento del cohete.
- Ruta para alcanzar el núcleo.
- Continuación de la partida después de completar uno o ambos finales.
- Rendimiento, controles y estabilidad adecuados para los dispositivos Android objetivo que se definan mediante pruebas.

La lista exacta de contenido, cantidades, balance y criterios de aceptación se desarrollará antes de comprometer cada hito.

## 10. Principios técnicos preliminares

Estas son hipótesis de arquitectura que deben validarse; no representan una decisión definitiva de motor:
- Separar los datos y la simulación del mundo de su representación gráfica.
- Dividir el mundo en regiones o fragmentos que puedan cargarse y descargarse.
- Persistir los cambios del terreno y las instalaciones.
- Evitar actualizar continuamente máquinas y sistemas que no necesitan trabajo.
- Usar niveles de detalle y representaciones simplificadas para objetos lejanos.
- Diseñar desde el inicio para memoria, rendimiento, temperatura, batería y controles táctiles de Android.
- Medir en dispositivos reales y establecer objetivos de rendimiento antes de ampliar la escala.
- Mantener una arquitectura extensible para el futuro sistema solar sin implementar prematuramente ese contenido.

## 11. Decisiones todavía abiertas

No se debe asumir que las siguientes características existen hasta que se decidan:
- Enemigos, combate y amenazas.
- Hambre, sed, oxígeno o supervivencia.
- Multijugador o juego exclusivamente individual.
- Electricidad, redes eléctricas y distribución de energía.
- Líquidos, gases y fluidos.
- Combustibles y consumo de máquinas.
- Vehículos y transporte de jugadores.
- Automatización de minería y construcción.
- Reglas de colocación, alineación, anclaje, colisión y ocupación de máquinas y construcciones sobre el terreno de un metro.
- Unidad de presentación de las reservas minerales (unidades abstractas, kg o toneladas).
- Valores de reserva inicial por tipo de bloque y unidades de presentación de reservas (unidades abstractas, kg o toneladas).
- Cantidad extraída por ciclo de minería manual y tasas de extracción de cada máquina.
- Forma visual de mostrar el desgaste y el agotamiento de los bloques.
- Capacidad, alcance y patrones de trabajo de las máquinas mineras.
- Escala del planeta y dimensiones del mundo.
- Estilo artístico, interfaz definitiva y dirección sonora.
- Modelo comercial, precio y monetización.
- Lista de dispositivos Android mínimos y objetivo de rendimiento.

Estas decisiones se tomarán cuando sean relevantes para el siguiente entregable, evitando abrir discusiones prematuras.

## 12. Referencias de investigación

Los siguientes juegos son referencias para estudiar decisiones de diseño, fortalezas, limitaciones y oportunidades de diferenciación:
- Minecraft — exploración, mundo de bloques y construcción.
- Factorio — automatización, logística y planificación industrial.
- Orebound — combinación de mundo voxel y automatización en primera persona.
- Techtonica — exploración y fábricas en primera persona.
- Satisfactory — construcción industrial y exploración planetaria.
- Factorio: Space Age — expansión de sistemas industriales hacia otros mundos.

El objetivo es aprender de sus soluciones y problemas, no copiar su contenido, identidad ni implementación.

## 13. Control de cambios del GDD

Este documento evoluciona con el proyecto. Las decisiones aprobadas deben registrarse en `docs/DECISIONS.md`. Las ideas no aprobadas deben identificarse como propuestas o preguntas abiertas.

Cada revisión importante debe indicar:
- Qué cambió.
- Por qué cambió.
- Qué decisión o evidencia lo respalda.
- Qué partes del diseño se ven afectadas.

No se debe presentar una hipótesis como una característica definitiva.
