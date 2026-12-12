# Reglas de trabajo — Deepstar Foundry

Estas reglas mantienen el proyecto enfocado, hacen que las decisiones sean compartidas y evitan que la planificación, las ideas nuevas o las tareas paralelas impidan terminar trabajo real.

## 1. Definir la visión global y desarrollar de forma incremental

Deepstar Foundry necesita una visión global coherente: pilares, experiencia central, sistemas principales, dependencias importantes y dirección de progresión. Ese mapa evita construir partes que se contradigan o que luego obliguen a rehacer la arquitectura.

**Pero no es necesario diseñar exhaustivamente el juego completo antes de empezar a construirlo.** No se deben cerrar todas las recetas, cifras, animaciones, comportamientos secundarios ni detalles de contenido por adelantado. Los prototipos son una herramienta principal de diseño: permiten descubrir si una idea funciona, si resulta divertida, si es viable en Android y si debe modificarse o descartarse.

Se trabajará en tres niveles:
- **Visión global:** para qué existe cada sistema y cómo se relaciona con los demás.
- **Prototipo:** probar cuanto antes las hipótesis técnicas y de jugabilidad que tengan mayor riesgo.
- **Especificación de producción:** concretar las reglas y el contenido cuando la experiencia y la tecnología hayan sido comprobadas.

La selección del motor y las primeras pruebas del mundo, del personaje y de la tecnología voxel deben ocurrir pronto. El GDD debe evolucionar a partir de lo que aprendamos construyendo el juego. La investigación documental no puede convertirse en una condición indefinida que impida generar una build.

Las versiones se planificarán como etapas de una misma visión, pero el diseño detallado de los sistemas podrá continuar durante el desarrollo. Cada etapa debe conservar una experiencia coherente y producir algo que se pueda jugar, mostrar o medir.

## 1.1 Calidad antes que cantidad — D-072

La selección de trabajo y contenido seguirá D-072: es preferible entregar menos sistemas, mecánicas, assets o materiales, pero con una función clara, buena integración y calidad verificable, que ampliar el proyecto con elementos superficiales, repetitivos o incompletos.

Antes de aceptar una ampliación relevante, el diseño debe explicar:
- Qué experiencia, decisión o capacidad nueva aporta al jugador.
- Por qué no basta con los sistemas u objetos que ya existen.
- Qué dependencias añade a progresión, interfaz, recursos, arte, localización, balance, persistencia y rendimiento.
- Cómo se comprobará que funciona y que alcanza el nivel de calidad esperado.

Una propuesta que no aporte valor distintivo se fusionará, simplificará, aparcará o descartará. Si una ampliación amenaza el entregable activo o su estándar de calidad, se aplazará o se hará un intercambio explícito de prioridades; no se dispersará el esfuerzo ni se rebajará la calidad de todo.

**No confundir calidad con perfeccionismo:** los prototipos pueden ser provisionales cuando su objetivo sea probar una hipótesis concreta. La rebanada representativa debe demostrar el nivel de experiencia, arte, usabilidad y rendimiento que buscamos. Una parte se considera terminada por sus criterios de aceptación y pruebas, no por seguir añadiendo microdetalle o pulido indefinidamente.

No se establecen cuotas fijas de cantidad. La expansión está permitida cuando el núcleo jugable y el proceso de producción demuestren que podemos mantener una calidad coherente.

## 2. Un único entregable activo

En cada momento habrá un entregable principal con objetivo, alcance y criterios de aceptación verificables. No se abrirán trabajos secundarios que desplacen ese objetivo.

**Entregable activo actual:** construir la primera rebanada visual jugable del planeta y del robot, aplicando la dirección voxel industrial estilizada aprobada en D-063.

### Decisiones visuales ya aprobadas

- **D-063:** voxel industrial estilizado. El terreno conservará su lectura voxel; los elementos construidos podrán utilizar formas submétricas elaboradas, placas, biseles y piezas mecánicas. El acabado será limpio, estilizado y reconocible, con una influencia industrial de ciencia ficción moderada, no semi-realista completa.
- **D-062:** el robot humanoide medirá 1,85 m. El terreno mantiene bloques base de 1 × 1 × 1 m.
- La hoja de ocho vistas aportada por el propietario es la referencia conceptual inicial del robot, no un asset aprobado ni un diseño definitivo. Su paleta amarilla/naranja, grafito, grises y azul/cian es provisional.
- **docs/ART_DIRECTION.md** contiene las reglas de aplicación y las referencias de investigación. Debe consultarse antes de crear assets nuevos.

### Cierre de la APK 0.3.7

El propietario confirmó el 11 de diciembre de 2026 que la APK 0.3.7 está bien. Se cierra la validación física de la mejora de usabilidad: las acciones principales del menú utilizan una barra fija separada del contenido desplazable. La CI Linux y Android ARM64 ya había superado la compilación en el run 48860585793.

La 0.3.6 permanece como la versión cuya prueba física confirmó menú, pausa/reanudación, personalización y persistencia de controles, sensibilidad, pantalla panorámica 1600×720, minería, salto, cámara, guardado, DBG y botón Atrás.

### Alcance de la primera rebanada visual

Crear una escena de prueba pequeña, no un bioma completo ni arte final. Debe incluir:
- Un área representativa de terreno voxel (aproximadamente 16 × 16 m) con bloques de 1 m³, desnivel o corte de excavación y una formación rocosa.
- Una muestra visual de mineral y una planta o árbol con silueta clara.
- El robot de 1,85 m, sus módulos iniciales de taladro y tala y una vista de referencia que permita revisar su silueta completa.
- Un objeto o una máquina industrial sencilla como prueba de contraste visual, sin implementar todavía la cadena industrial.
- Una vista jugable en primera persona para revisar escala, lectura y materiales en el dispositivo objetivo.

### Criterios de cierre

- El terreno se reconoce como voxel modificable y conserva la escala base de 1 m³.
- El robot tiene una silueta humanoide industrial clara y una escala coherente de 1,85 m.
- El Módulo de minería y el módulo para la tala se entienden como módulos corporales desplegables; el taladro es la forma física que adopta la extremidad al ejecutar la minería.
- Naturaleza y maquinaria contrastan sin parecer assets de juegos diferentes.
- Rocas y minerales se leen sin depender exclusivamente de luces o brillos.
- La escena permanece legible en el SM-A035M a 1600 × 720.
- Se revisan rendimiento, luces, materiales y efectos con una escena representativa. El 70 % + MSAA 2× sigue siendo una referencia de benchmark, no un preset gráfico definitivo.

### Después de cerrar la primera rebanada

Ajustar el lenguaje visual con la evaluación del propietario y las pruebas Android. Después ampliar el entorno y desarrollar los assets y sistemas jugables necesarios para avanzar hacia la primera cadena industrial, sin construir de una vez el planeta completo.

## 3. Método de decisiones compartidas

La forma normal de tomar decisiones de diseño y dirección será:

1. **Enmarcar la decisión.** Explicar qué debemos decidir, por qué importa y qué objetivo debe cumplir.
2. **Investigar.** Consultar información y precedentes relevantes para esa decisión. Distinguir hechos comprobados, estimaciones, hipótesis y opiniones.
3. **Presentar opciones reales.** Normalmente ofrecer entre 2 y 4 alternativas útiles, sin inventar diferencias artificiales ni ocultar una opción claramente mejor. Cuando solo exista una solución razonable, explicarlo directamente.
4. **Comparar.** Explicar ventajas, desventajas, riesgos, complejidad, coste o esfuerzo, mantenimiento, impacto en el juego y flexibilidad futura, según corresponda.
5. **Recomendar.** El asistente debe indicar cuál considera la mejor opción y justificarla con los objetivos del proyecto y la evidencia disponible. También debe señalar incertidumbres o condiciones que podrían cambiar la recomendación.
6. **Elegir juntos.** El propietario elige la opción que más le convenza. La recomendación del asistente no se considera una decisión aprobada por sí sola.
7. **Registrar y ejecutar.** Una vez elegida, se registra la decisión cuando sea importante para el proyecto y se continúa con el entregable activo.

La presentación de opciones debe ser comprensible para alguien que no programa. Los detalles técnicos se traducirán a consecuencias prácticas para el juego.

### 3.1 Responsabilidades

- **Propietario:** aporta la visión, decide la dirección creativa y estratégica, elige entre las alternativas y evalúa el resultado.
- **Asistente:** investiga, detecta alternativas, analiza riesgos y consecuencias, recomienda una opción, realiza el trabajo técnico y comprueba lo que pueda comprobarse.

El asistente no debe trasladar al propietario decisiones técnicas pequeñas que pueda resolver profesionalmente. Tampoco debe tomar por su cuenta decisiones creativas importantes que corresponden al propietario.

### 3.2 Cuándo preguntar y cuándo actuar

Se consultará al propietario para decisiones creativas importantes, cambios considerables de alcance, compromisos económicos, publicación en su nombre, acciones irreversibles o riesgos significativos.

Los detalles técnicos reversibles y de bajo riesgo se resolverán con autonomía y se comunicarán en el informe. No se pedirá aprobación para cada pequeño ajuste.

### 3.3 Una decisión principal cada vez

Para no dispersarnos, normalmente se presentará una sola decisión importante por turno. Se podrán agrupar varias únicamente cuando estén directamente relacionadas y elegirlas por separado produzca contradicciones o trabajo repetido.

Si el propietario no está convencido por ninguna opción, se reformulará el problema y se investigarán alternativas mejores. No se forzará una elección.

## 4. Profundidad de investigación sin desviaciones

Investigar a fondo significa reunir evidencia suficiente para decidir bien sobre el asunto activo. Durante el diseño integral sí se deben abrir y conectar todas las cuestiones que puedan alterar la arquitectura o la coherencia del juego; se evitarán únicamente las digresiones que no aporten a esa visión.

La profundidad será proporcional al impacto:
- **Alta:** decisiones difíciles de revertir o que afectan arquitectura, alcance, rendimiento, seguridad, costes o identidad del juego. Requieren investigación y comparación cuidadosas.
- **Media:** decisiones que afectan varias mecánicas o entregables. Requieren comparar alternativas pertinentes.
- **Baja:** detalles reversibles y locales. Se resuelven sin investigación extensa.

La investigación debe tener un límite y un resultado. Debe terminar cuando existan opciones viables, sus principales consecuencias estén claras y haya evidencia suficiente para recomendar. Si queda incertidumbre importante, se debe proponer una prueba concreta y acotada en lugar de seguir especulando. Ninguna investigación puede permanecer abierta indefinidamente: se fija una hipótesis, se prueba, se revisa el resultado y se decide si continuar, cambiar de enfoque o aparcarla.

## 5. Regla contra las desviaciones

Cuando aparezca una idea o sistema nuevo:
1. Se registra en el mapa global de sistemas, el backlog o las preguntas abiertas.
2. Se comprueba si afecta a dependencias, interfaces, progresión o arquitectura de un sistema que se está definiendo.
3. Si existe una dependencia real, se incorpora al análisis del diseño integral aunque su implementación vaya en una versión posterior.
4. Si no tiene relación estructural con el entregable activo, se aparca sin desplazarlo.

No se abrirán investigaciones amplias, prototipos ni documentos secundarios por simple curiosidad mientras haya un entregable activo que terminar.

## 6. Cuándo se considera terminado

Un entregable solo se cierra cuando:
- Cumple sus criterios de aceptación y el estándar de calidad acordado para su etapa.
- Su función y comportamiento son comprensibles y coherentes con el resto del juego.
- Se han realizado las comprobaciones apropiadas, incluidas las pruebas de integración, localización y rendimiento cuando correspondan.
- Los problemas conocidos están corregidos o documentados.
- Los archivos y decisiones están guardados en el repositorio.
- El estado del proyecto está actualizado.

Un prototipo no necesita arte final si está probando una hipótesis; no debe presentarse como contenido terminado. Una rebanada representativa sí debe demostrar una calidad visual, técnica y de experiencia sostenible.

No se marcará como implementado o probado algo que solamente se haya propuesto o descrito.

## 7. Registro de decisiones

Las decisiones importantes se guardarán en `docs/DECISIONS.md` y, cuando afecten al diseño del juego, también se reflejarán en el GDD.

Cada registro debe identificar:
- El problema o pregunta.
- Las opciones consideradas.
- La opción elegida y quién la aprobó.
- La razón principal de la elección.
- Las consecuencias, riesgos o compromisos aceptados.
- La fecha y el estado.

Las recomendaciones todavía no aprobadas deben mantenerse como propuestas. Una decisión aceptada no se cambiará silenciosamente: si nueva evidencia exige revisarla, se documentará el cambio y su motivo.

## 8. Comunicación e informes

Los informes deben centrarse en:
- Qué se terminó.
- Qué se comprobó.
- Qué queda pendiente dentro del entregable actual.
- Qué decisión del propietario hace falta, si alguna.
- Cuál es el siguiente entregable y por qué.

Cuando se solicite una decisión, la respuesta debe terminar con una pregunta clara para que el propietario elija. No se deben mezclar muchas preguntas independientes en un solo turno.

No se enviarán listas de tareas técnicas para que el propietario programe. El propietario decide la dirección y evalúa la experiencia; el asistente realiza el trabajo técnico posible.

## 9. Progreso pequeño pero completo

Si un entregable grande debe dividirse, cada parte debe tener un resultado útil y criterios de cierre propios. No se abrirán múltiples partes a la vez sin necesidad.

## 10. Registro del estado

El GDD, el registro de decisiones y el roadmap deben reflejar el estado real. La documentación debe ser breve y útil, no una actividad paralela que sustituya la construcción del juego.

## Referencias metodológicas

Este proceso adapta prácticas de registros de decisiones (ADR): documentar contexto, alternativas, elección y consecuencias, manteniendo la historia de por qué se decidió algo. Se simplifica para una colaboración entre el propietario del juego y un asistente técnico:
- [Architecture Decision Records — plantillas y enfoques](https://github.com/architecture-decision-record/architecture-decision-record)
- [Thoughtworks — Lightweight Architecture Decision Records](https://www.thoughtworks.com/content/dam/thoughtworks/documents/report/thoughtworks-enterprise-architecture-playbook.pdf)
- [Atlassian — marco DACI para clarificar responsabilidades en decisiones](https://www.atlassian.com/es/team-playbook/plays/daci)
