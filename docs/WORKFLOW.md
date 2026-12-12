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

El orden oficial de trabajo se mantiene en `docs/DEVELOPMENT_ROADMAP.md`. Ese archivo es el documento rector para hitos, estado, prioridad, alcance y criterios de avance. Este workflow establece cómo ejecutarlos; no debe mantener una hoja de ruta paralela.

### Hito visual 0.4.0 — cerrado

El propietario confirmó que la versión 0.4.0 está bien el 11 de diciembre de 2026. Se cierra la primera rebanada visual y la base bilingüe inicial. No se debe volver a solicitar esa validación ni repetir el checklist como condición para comenzar el siguiente hito.

La rebanada contiene referencias provisionales de robot, árbol y maquinaria; no son assets finales ni mecánicas implementadas. La localización de 118 claves es una base inicial que deberá ampliarse al construir nuevos sistemas.

### Entregable activo — M1: recolección manual e inventario persistente

El prototipo actual permite extraer bloques y guardar los cambios del terreno, pero la operación de minería todavía no genera objetos para el jugador ni existe un inventario persistente. El siguiente paso es cerrar esa conexión antes de añadir fabricación, hornos o máquinas industriales.

El objetivo de M1 es: bloque extraíble → resultado de minería → objeto correcto → inventario → guardado/carga. El alcance, la secuencia M1-A a M1-E y sus criterios están definidos en `docs/DEVELOPMENT_ROADMAP.md`.

No se fijan todavía el número de ranuras, tamaños de pila, cantidades de extracción, recetas ni capacidades. D-021 y D-070 deben respetarse. Los IDs técnicos no dependen de etiquetas traducidas; los nombres canónicos deben mantenerse en español latinoamericano e inglés.

### Orden posterior

Después de M1, el orden previsto es M2 (Madera, tala, fabricación básica y Horno de piedra), M3 (Perforadora minera de combustión), M4 (logística inicial, cuando R-007 se resuelva), M5 (electrónica temprana y prospección) y M6 (expansión del mundo/progresión). No iniciar varios hitos en paralelo ni asumir que propuestas pendientes están aprobadas.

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


### Protección de pruebas automatizadas

Los comandos headless de Godot usados como pruebas deben tener un timeout individual de 60 segundos (con 5 segundos de gracia de terminación) y un mensaje de CI que permita identificar exactamente qué prueba se bloqueó. El timeout del job completo sigue siendo una protección secundaria para instalaciones, exportación y otros pasos no cubiertos por un test individual. No se debe aumentar el timeout para ocultar una espera infinita: primero se identifica y corrige la prueba o el proceso que se bloquea.
