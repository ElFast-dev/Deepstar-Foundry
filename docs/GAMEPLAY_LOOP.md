# Gameplay loop — Deepstar Foundry

> **Versión:** 0.2.0  
> **Estado:** Modelo de progresión híbrida elegido por el propietario; detalle del ciclo y primer arco aún en desarrollo.  
> **Fecha:** 10 de diciembre de 2026  
> **Entregable activo:** definir el ciclo principal del juego.

## 1. Objetivo

Definir cómo se conectan la exploración en primera persona, la extracción de recursos, la construcción, la automatización, el escáner, la investigación y la expansión.

La intención es que Deepstar Foundry no se sienta como dos juegos separados. La exploración debe ayudar a desarrollar la fábrica y la fábrica debe ampliar las posibilidades de exploración.

## 2. Hallazgos de la investigación

### 2.1 Factorio

El inicio de Factorio muestra una transición clara desde la recolección manual hacia la automatización: el jugador obtiene recursos, coloca un taladro de minería y un horno, organiza su alimentación y empieza a producir materiales automáticamente. Su guía de primeros pasos enfatiza la necesidad de contar con recursos iniciales relativamente próximos para que las primeras cadenas logísticas sean comprensibles. El tutorial progresa después hacia energía, investigación y transporte automatizado.

**Lección para Deepstar Foundry:** la primera automatización debe llegar pronto y resolver una tarea que el jugador ya experimentó manualmente. El jugador debe percibir por qué la máquina es útil.

Fuentes:
- https://wiki.factorio.com/Quick_Start_Guide
- https://wiki.factorio.com/Tutorial

### 2.2 Satisfactory

Satisfactory organiza gran parte de su progresión a través de hitos. Entregar piezas fabricadas desbloquea edificios, recetas, equipos y mejoras del escáner. Entre sus primeros hitos se encuentran nuevas estaciones de fabricación, fundición, cables, cintas transportadoras y ampliaciones de la información de recursos que ofrece el escáner.

**Lección para Deepstar Foundry:** los avances deben traducirse en capacidades visibles y comprensibles, no solamente en números o niveles. El escáner puede evolucionar junto con la industria.

Fuentes:
- https://satisfactory.wiki.gg/wiki/Milestones
- https://satisfactory.wiki.gg/wiki/Progression

### 2.3 Techtonica

Techtonica integra la exploración en primera persona con excavación, descubrimiento de depósitos, instalaciones de investigación, artefactos escaneables, maquinaria especializada y fábricas automatizadas. La exploración subterránea puede revelar recursos y tecnologías; la maquinaria permite profundizar y transformar el entorno.

**Lección para Deepstar Foundry:** explorar debe ofrecer recompensas funcionales y abrir nuevas posibilidades industriales. Las fábricas, a su vez, deben facilitar expediciones más ambiciosas.

Fuente:
- https://store.steampowered.com/app/1457320/Techtonica/

### 2.4 Restricciones reales de Android

La documentación oficial de Android recomienda medir rendimiento por escena, comprobar si el límite está en CPU o GPU, optimizar el cuello de botella y validar los cambios mediante pruebas, incluyendo parámetros térmicos.

**Implicación:** el gameplay loop puede ser ambicioso, pero su implementación deberá poder escalarse y probarse en dispositivos reales. No se asumirá que las fábricas, el mapa y las máquinas pueden actualizarse sin límite.

Fuente:
- https://developer.android.com/games/optimize/gameperformance

## 3. Tres modelos posibles para impulsar la progresión

La decisión sobre el modelo principal de progresión ya está tomada. Esta sección conserva la comparación como registro de las alternativas consideradas.

### Opción A — Progresión industrial

El jugador desbloquea tecnologías principalmente fabricando componentes o productos de investigación en su fábrica.

**Ventajas**
- Refuerza la automatización como actividad central.
- Ofrece objetivos de producción claros.
- Hace que ampliar y optimizar la fábrica tenga valor constante.
- Es fácil de comunicar mediante recetas, laboratorios y requisitos visibles.

**Desventajas**
- La exploración puede convertirse en una actividad secundaria dedicada solamente a encontrar más minerales.
- Puede sentirse demasiado cercano a una progresión industrial tradicional.
- Si no se diseña bien, puede producir cadenas de requisitos repetitivas.

### Opción B — Progresión por descubrimiento

El jugador desbloquea tecnologías principalmente explorando, escaneando lugares, encontrando muestras, instalaciones, artefactos o fenómenos del planeta.

**Ventajas**
- Da una razón directa para explorar.
- El mundo puede revelar sorpresas y tecnologías.
- El escáner tiene una función muy importante desde el principio.
- Puede dar una identidad de descubrimiento y misterio al juego.

**Desventajas**
- La fábrica puede convertirse en un medio secundario para conseguir recursos.
- El avance puede depender demasiado de encontrar lugares concretos.
- Hay que diseñar suficientes descubrimientos significativos para sostener toda la progresión.

### Opción C — Progresión híbrida: descubrimiento + capacidad industrial

El jugador descubre información, muestras, instalaciones o fenómenos en el mundo, pero necesita una fábrica para analizar, procesar o construir los componentes que convierten ese descubrimiento en una nueva capacidad.

**Ventajas**
- La exploración y la automatización se necesitan mutuamente.
- El escáner tiene una función natural dentro de la progresión.
- La fábrica no es solo un requisito de fabricación: permite aprovechar lo descubierto.
- La exploración no es solo buscar más mineral: permite encontrar oportunidades y conocimientos nuevos.
- Puede conectar de forma coherente la superficie, las profundidades y las dos rutas finales.

**Desventajas**
- Requiere más diseño y equilibrio que las otras opciones.
- Debemos evitar pedir dos veces lo mismo o crear requisitos artificiales.
- Si cada tecnología exige demasiados hallazgos y componentes, la progresión puede volverse lenta.

## 4. Recomendación del equipo

**Recomiendo la opción C: progresión híbrida.**

Es la que mejor conecta los pilares aprobados de Deepstar Foundry: exploración voxel, automatización industrial y escáner progresivo.

Para evitar que se convierta en un sistema complicado, propongo una regla sencilla:

- La exploración proporciona descubrimientos y datos que el jugador no consigue simplemente quedándose en la fábrica.
- La industria produce los materiales, herramientas y equipos necesarios para investigar y aprovechar esos descubrimientos.
- La investigación transforma ambos en nuevas capacidades.

No propongo que todas las tecnologías tengan que usar exactamente la misma receta. Los requisitos pueden variar según la tecnología, siempre que la lógica sea comprensible y el jugador tenga objetivos claros.

**Estado:** Decisión aprobada por el propietario. La opción C queda adoptada como modelo de progresión de Deepstar Foundry.

## 5. Borrador del ciclo principal

El ciclo principal acordado para continuar desarrollando es:

1. **Explorar:** recorrer el mundo en primera persona y reconocer lugares, formaciones y recursos.
2. **Descubrir:** localizar depósitos, materiales, señales o puntos de interés que abran posibilidades.
3. **Extraer:** obtener recursos manualmente al principio y después utilizar maquinaria.
4. **Procesar y fabricar:** convertir recursos en materiales y componentes útiles.
5. **Construir:** colocar máquinas, instalaciones y sistemas logísticos.
6. **Automatizar:** conectar extracción, transporte y procesamiento para reducir trabajo manual y aumentar producción.
7. **Investigar:** combinar descubrimientos de campo con capacidad industrial para desbloquear nuevas tecnologías.
8. **Ampliar capacidades:** mejorar herramientas, maquinaria y escáner para acceder a nuevas zonas y posibilidades.
9. **Explorar más lejos o más profundo:** utilizar la tecnología conseguida para encontrar recursos y descubrimientos nuevos.
10. **Repetir a mayor escala:** construir una infraestructura más avanzada y preparar los grandes objetivos del planeta.

## 6. Primer arco jugable ilustrativo

Como primera hipótesis de experiencia, el arco inicial podría ser:

1. El jugador comienza con herramientas básicas y necesita localizar un recurso cercano.
2. Extrae una cantidad limitada manualmente y aprende para qué se utiliza.
3. Construye una instalación de procesamiento sencilla.
4. Coloca la primera máquina de extracción y consigue producir automáticamente.
5. Fabrica las piezas para construir el primer escáner.
6. El escáner revela información limitada del entorno y permite planificar mejor la expansión.
7. El jugador encuentra un nuevo descubrimiento o recurso que requiere tecnología adicional.
8. Amplía la fábrica, procesa nuevos materiales e investiga una mejora.
9. La mejora permite explorar una zona o profundidad que antes no estaba disponible.

Este arco es ilustrativo: todavía no define la historia inicial, los recursos concretos, las recetas, el tipo de energía, los peligros ni el contenido del tutorial.

## 7. Reglas de diseño que deben proteger el ciclo

- No obligar al jugador a repetir tareas manuales que ya puede automatizar de forma razonable.
- Cada nueva máquina debe resolver un problema o abrir una posibilidad reconocible.
- La exploración debe ofrecer algo más que depósitos de mayor tamaño.
- La fábrica debe tener objetivos más interesantes que producir materiales sin propósito.
- El escáner debe evolucionar de forma útil y visible.
- La progresión debe ofrecer objetivos cercanos y objetivos de largo plazo.
- No introducir enemigos, hambre, combate, multijugador u otros sistemas sin una decisión de diseño específica.
- No definir cantidades, tiempos de fabricación ni balance antes de probar el ciclo.

## 8. Criterios para completar el diseño del gameplay loop

El diseño del gameplay loop podrá considerarse aprobado cuando:
1. El propietario haya elegido el modelo principal de progresión (A, B o C), o una alternativa acordada.
2. La relación entre exploración, fábrica, investigación y escáner esté descrita con claridad.
3. El primer arco jugable tenga un principio, una primera automatización y un siguiente objetivo claro.
4. El ciclo explique cómo se amplían las capacidades sin definir prematuramente todos los sistemas secundarios.
5. La decisión y el ciclo aceptado estén registrados en el GDD y en el registro de decisiones.

## 9. Decisión registrada

**Elegida: opción C — progresión híbrida.**

El propietario confirmó que el progreso debe surgir de la combinación entre descubrimientos de exploración y capacidad industrial para convertirlos en nuevas tecnologías.

La decisión queda registrada como D-016 en `docs/DECISIONS.md` y se incorpora al GDD.

La escala de los bloques del terreno es una cuestión relacionada con la construcción del mundo, pero se mantiene como decisión separada. La propuesta de un bloque de 1 × 1 × 1 metro está en evaluación y no altera la decisión de progresión.
