# Reglas de trabajo — Deepstar Foundry

Estas reglas mantienen el proyecto enfocado, hacen que las decisiones sean compartidas y evitan que la planificación, las ideas nuevas o las tareas paralelas impidan terminar trabajo real.

## 1. Un único entregable activo

En cada momento habrá un entregable principal claramente definido. No se empezará otro entregable principal hasta que el actual esté terminado, comprobado y documentado, salvo que exista un bloqueo real que impida continuar.

Antes de empezar, se establecerán el objetivo, el alcance, el resultado verificable y los criterios de aceptación. No hace falta planificar cada detalle futuro; sí hace falta saber qué significa terminar el trabajo actual.

## 2. Método de decisiones compartidas

La forma normal de tomar decisiones de diseño y dirección será:

1. **Enmarcar la decisión.** Explicar qué debemos decidir, por qué importa y qué objetivo debe cumplir.
2. **Investigar.** Consultar información y precedentes relevantes para esa decisión. Distinguir hechos comprobados, estimaciones, hipótesis y opiniones.
3. **Presentar opciones reales.** Normalmente ofrecer entre 2 y 4 alternativas útiles, sin inventar diferencias artificiales ni ocultar una opción claramente mejor. Cuando solo exista una solución razonable, explicarlo directamente.
4. **Comparar.** Explicar ventajas, desventajas, riesgos, complejidad, coste o esfuerzo, mantenimiento, impacto en el juego y flexibilidad futura, según corresponda.
5. **Recomendar.** El asistente debe indicar cuál considera la mejor opción y justificarla con los objetivos del proyecto y la evidencia disponible. También debe señalar incertidumbres o condiciones que podrían cambiar la recomendación.
6. **Elegir juntos.** El propietario elige la opción que más le convenza. La recomendación del asistente no se considera una decisión aprobada por sí sola.
7. **Registrar y ejecutar.** Una vez elegida, se registra la decisión cuando sea importante para el proyecto y se continúa con el entregable activo.

La presentación de opciones debe ser comprensible para alguien que no programa. Los detalles técnicos se traducirán a consecuencias prácticas para el juego.

### 2.1 Responsabilidades

- **Propietario:** aporta la visión, decide la dirección creativa y estratégica, elige entre las alternativas y evalúa el resultado.
- **Asistente:** investiga, detecta alternativas, analiza riesgos y consecuencias, recomienda una opción, realiza el trabajo técnico y comprueba lo que pueda comprobarse.

El asistente no debe trasladar al propietario decisiones técnicas pequeñas que pueda resolver profesionalmente. Tampoco debe tomar por su cuenta decisiones creativas importantes que corresponden al propietario.

### 2.2 Cuándo preguntar y cuándo actuar

Se consultará al propietario para decisiones creativas importantes, cambios considerables de alcance, compromisos económicos, publicación en su nombre, acciones irreversibles o riesgos significativos.

Los detalles técnicos reversibles y de bajo riesgo se resolverán con autonomía y se comunicarán en el informe. No se pedirá aprobación para cada pequeño ajuste.

### 2.3 Una decisión principal cada vez

Para no dispersarnos, normalmente se presentará una sola decisión importante por turno. Se podrán agrupar varias únicamente cuando estén directamente relacionadas y elegirlas por separado produzca contradicciones o trabajo repetido.

Si el propietario no está convencido por ninguna opción, se reformulará el problema y se investigarán alternativas mejores. No se forzará una elección.

## 3. Profundidad de investigación sin desviaciones

Investigar a fondo significa reunir evidencia suficiente para decidir bien sobre el asunto activo; no significa abrir todas las cuestiones relacionadas con el juego.

La profundidad será proporcional al impacto:
- **Alta:** decisiones difíciles de revertir o que afectan arquitectura, alcance, rendimiento, seguridad, costes o identidad del juego. Requieren investigación y comparación cuidadosas.
- **Media:** decisiones que afectan varias mecánicas o entregables. Requieren comparar alternativas pertinentes.
- **Baja:** detalles reversibles y locales. Se resuelven sin investigación extensa.

La investigación debe terminar cuando existan opciones viables, sus principales consecuencias estén claras y haya evidencia suficiente para recomendar. Si queda incertidumbre importante, se debe proponer una prueba concreta en lugar de especular indefinidamente.

## 4. Regla contra las desviaciones

Cuando aparezca una idea nueva durante una tarea:
1. Se registra en el backlog o en las preguntas abiertas.
2. Se comprueba si es imprescindible para completar el entregable activo.
3. Si no lo es, no interrumpe el trabajo.
4. Se revisa cuando el entregable actual esté cerrado o durante una revisión de alcance acordada.

No se abrirán investigaciones amplias, prototipos ni documentos secundarios por simple curiosidad mientras haya un entregable activo que terminar.

## 5. Cuándo se considera terminado

Un entregable solo se cierra cuando:
- Cumple sus criterios de aceptación.
- Se han realizado las comprobaciones apropiadas.
- Los problemas conocidos están corregidos o documentados.
- Los archivos y decisiones están guardados en el repositorio.
- El estado del proyecto está actualizado.

No se marcará como implementado o probado algo que solamente se haya propuesto o descrito.

## 6. Registro de decisiones

Las decisiones importantes se guardarán en `docs/DECISIONS.md` y, cuando afecten al diseño del juego, también se reflejarán en el GDD.

Cada registro debe identificar:
- El problema o pregunta.
- Las opciones consideradas.
- La opción elegida y quién la aprobó.
- La razón principal de la elección.
- Las consecuencias, riesgos o compromisos aceptados.
- La fecha y el estado.

Las recomendaciones todavía no aprobadas deben mantenerse como propuestas. Una decisión aceptada no se cambiará silenciosamente: si nueva evidencia exige revisarla, se documentará el cambio y su motivo.

## 7. Comunicación e informes

Los informes deben centrarse en:
- Qué se terminó.
- Qué se comprobó.
- Qué queda pendiente dentro del entregable actual.
- Qué decisión del propietario hace falta, si alguna.
- Cuál es el siguiente entregable y por qué.

Cuando se solicite una decisión, la respuesta debe terminar con una pregunta clara para que el propietario elija. No se deben mezclar muchas preguntas independientes en un solo turno.

No se enviarán listas de tareas técnicas para que el propietario programe. El propietario decide la dirección y evalúa la experiencia; el asistente realiza el trabajo técnico posible.

## 8. Progreso pequeño pero completo

Si un entregable grande debe dividirse, cada parte debe tener un resultado útil y criterios de cierre propios. No se abrirán múltiples partes a la vez sin necesidad.

## 9. Registro del estado

El GDD, el registro de decisiones y el roadmap deben reflejar el estado real. La documentación debe ser breve y útil, no una actividad paralela que sustituya la construcción del juego.

## Referencias metodológicas

Este proceso adapta prácticas de registros de decisiones (ADR): documentar contexto, alternativas, elección y consecuencias, manteniendo la historia de por qué se decidió algo. Se simplifica para una colaboración entre el propietario del juego y un asistente técnico:
- [Architecture Decision Records — plantillas y enfoques](https://github.com/architecture-decision-record/architecture-decision-record)
- [Thoughtworks — Lightweight Architecture Decision Records](https://www.thoughtworks.com/content/dam/thoughtworks/documents/report/thoughtworks-enterprise-architecture-playbook.pdf)
- [Atlassian — marco DACI para clarificar responsabilidades en decisiones](https://www.atlassian.com/es/team-playbook/plays/daci)
