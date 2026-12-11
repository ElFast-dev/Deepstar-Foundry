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

## 2. Un único entregable activo

En cada momento habrá un entregable principal con objetivo, alcance y criterios de aceptación verificables. No se abrirán trabajos secundarios que desplacen ese objetivo.

**Entregable activo actual:** definir y aprobar la dirección visual global de Deepstar Foundry para el planeta, el robot y la maquinaria industrial. La dirección visual todavía no está decidida. La hoja del robot aportada por el propietario es una referencia conceptual, no el diseño final.

### Cierre de la APK 0.3.7

El propietario confirmó el 11 de diciembre de 2026 que la APK 0.3.7 está bien. Se cierra la validación física de la mejora de usabilidad: las acciones principales del menú utilizan una barra fija separada del contenido desplazable. La CI Linux y Android ARM64 ya había superado la compilación en el run 48860585793. No se añaden métricas ni resultados específicos que el propietario no haya comunicado.

La 0.3.6 permanece como la versión cuya prueba física confirmó menú, pausa/reanudación, personalización y persistencia de controles, sensibilidad, pantalla panorámica 1600×720, minería, salto, cámara, guardado, DBG y botón Atrás.

### Nueva referencia de escala del protagonista

D-062 establece una altura de referencia de **1,85 m** para el robot humanoide, sustituyendo los 2 m originales de D-024. El terreno mantiene bloques de 1 × 1 × 1 m. Las proporciones finales, la altura de cámara y la colisión se definirán al construir el prototipo visual.

### Alcance del entregable activo: dirección visual

La elección debe establecer un lenguaje común para terreno voxel, rocas, vegetación, recursos, robot, herramientas, máquinas, fábricas, iluminación, materiales y efectos. Se compararán opciones que difieran realmente en geometría, nivel de detalle, materiales y paleta; no se elegirá un estilo solo por una imagen atractiva aislada.

**Criterios de cierre:**
- Elegir una dirección visual principal y describir sus reglas de forma comprensible.
- Aclarar qué elementos mantienen geometría voxel marcada y cuáles pueden utilizar formas submétricas o superficies suavizadas.
- Definir el tratamiento general de materiales, color, iluminación y densidad de detalle, sin diseñar cada asset.
- Confirmar que la referencia de robot es compatible con el lenguaje elegido y qué debe simplificarse o modificarse.
- Fijar una prueba visual pequeña que pueda evaluarse en el teléfono antes de producir arte definitivo.

### Siguiente entregable después de aprobar la dirección visual

Crear la primera rebanada visual jugable: una pequeña región de planeta voxel de 1 × 1 × 1 m por bloque y el robot modular de 1,85 m con sus módulos iniciales de taladro y tala. El objetivo será validar coherencia, escala, legibilidad, animación básica y rendimiento Android antes de ampliar el mundo o fabricar contenido artístico a gran escala.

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
- Cumple sus criterios de aceptación.
- Se han realizado las comprobaciones apropiadas.
- Los problemas conocidos están corregidos o documentados.
- Los archivos y decisiones están guardados en el repositorio.
- El estado del proyecto está actualizado.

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
