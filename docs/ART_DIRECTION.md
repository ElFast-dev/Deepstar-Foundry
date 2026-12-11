# Dirección visual — Deepstar Foundry

> **Decisión:** D-063 — voxel industrial estilizado.
> **Estado:** dirección visual principal aprobada por el propietario el 11 de diciembre de 2026. Esta guía fija el lenguaje común y sus límites; no significa que cada asset, color o material esté terminado.
> **Personaje:** robot humanoide de 1,85 m (D-062).
> **Terreno:** bloques base de 1 × 1 × 1 m (D-017).
> **Plataforma:** Android; la primera validación visual se realizará en el Samsung SM-A035M.

## 1. Identidad visual elegida

Deepstar Foundry utilizará un estilo **voxel industrial estilizado**. El mundo natural conservará una lectura voxel clara y modificable. Los elementos construidos —robot, herramientas, máquinas, cintas, edificios y cápsulas— podrán utilizar geometría más elaborada, biseles controlados, cilindros, articulaciones y placas mecánicas, manteniendo formas simples, contundentes y fáciles de reconocer.

La dirección incorpora una influencia moderada de ciencia ficción industrial en la construcción de objetos, pero **no** persigue el semi-realismo completo de la opción D. Tampoco obliga a convertir cada objeto en un cubo ni a que todas las superficies naturales y artificiales tengan la misma geometría.

La intención es que el jugador reconozca tres cosas de inmediato:
1. Está recorriendo y modificando un planeta voxel.
2. Las máquinas y estructuras son tecnología industrial fabricada, modular y funcional.
3. El robot pertenece al mismo universo visual que ese planeta y esa industria.

## 2. Principios que deben mantenerse

### 2.1 Terreno voxel reconocible

- Los bloques completos de terreno mantienen la escala de 1 × 1 × 1 m establecida en D-017.
- La superficie excavable conserva formas cúbicas, escalonadas y legibles; su silueta debe comunicar que el terreno puede retirarse, excavarse o construirse.
- La variedad geológica se consigue mediante agrupaciones, estratos, formas de depósitos y variaciones controladas de color/material, no añadiendo ruido visual fino a cada bloque.
- La geometría submétrica se permite en plantas, raíces, cristales, piezas sueltas y elementos decorativos, pero no cambia la unidad ni las reglas del terreno voxel.
- No se copiará la apariencia, las texturas ni la composición de Minecraft u otro juego.

### 2.2 Naturaleza e industria deben contrastar, pero pertenecer al mismo mundo

- El planeta puede utilizar formas orgánicas estilizadas, agrupaciones naturales y perfiles propios de cada bioma, manteniendo una lectura limpia.
- Las máquinas deben tener siluetas más geométricas y construidas, masas visuales claras y piezas funcionales reconocibles.
- El contraste entre un entorno natural relativamente suave y máquinas industriales robustas ayudará a distinguir fábricas y rutas logísticas cuando crezcan.
- No se utilizará suciedad, óxido, arañazos o grunge de alta frecuencia como sustituto de diseño. El desgaste podrá existir, pero será selectivo, limpio y legible.

### 2.3 Silueta y lectura antes que microdetalle

Cada asset deberá reconocerse primero por su forma general. Se priorizarán tres niveles:
1. **Forma primaria:** silueta, volumen y función principal.
2. **Forma secundaria:** placas, uniones, articulaciones, soportes, entradas y salidas.
3. **Acentos:** luces, indicadores, marcas, tornillos y pequeños detalles.

El nivel tercero nunca debe destruir la lectura de los dos primeros. Los detalles que no se distingan en el teléfono o desde la cámara normal no justifican automáticamente más geometría, texturas o materiales.

### 2.4 Coherencia y modularidad

Las familias de objetos compartirán reglas de escala, biseles, proporciones, materiales y codificación visual. Las máquinas pueden diferenciarse por silueta y por su función; no deben depender únicamente de etiquetas o colores para ser reconocibles. Las piezas repetidas deberán poder reutilizarse y combinarse sin que la fábrica parezca una colección de assets de estilos distintos.

## 3. Reglas por familia visual

### 3.1 Robot protagonista

La hoja de ocho vistas aportada por el propietario es la referencia conceptual inicial. Se conserva como punto de partida para:
- Silueta humanoide y postura de trabajador/explorador.
- Armadura exterior con placas grandes y definidas.
- Estructura interna mecánica y articulaciones visibles.
- Mochila o módulo dorsal reconocible.
- Contraste entre armadura cálida y estructura mecánica oscura.

La paleta amarilla/naranja, grafito, grises y acentos azul/cian de la hoja se considera **paleta provisional de referencia**, no una especificación cromática definitiva.

El robot medirá 1,85 m. La forma definitiva, las proporciones de cada parte, los elementos pequeños de la cabeza, la mochila y la asignación de módulos a izquierda/derecha se comprobarán durante el modelo y la prueba jugable.

Los módulos iniciales de taladro y tala deberán integrarse en el cuerpo: la extremidad compatible se transforma o despliega de manera mecánica al iniciar la tarea y vuelve a su forma normal al terminar. No deben parecer herramientas convencionales sujetas en la mano ni objetos que aparecen sin mecanismo.

El modelo deberá diseñarse también pensando en primera persona: brazos, manos y módulos que aparezcan en pantalla deben ser legibles, estar correctamente escalados y no tapar de forma innecesaria la zona de interacción.

### 3.2 Máquinas e infraestructura

- Las máquinas tendrán volúmenes industriales robustos, siluetas específicas y una jerarquía visual que permita distinguir perforadora, horno, insertador, divisor, almacén y otras familias.
- Se podrán utilizar piezas cilíndricas, placas biseladas, raíles, pistones, cubiertas y conductos, sin perseguir una reproducción fotográfica de maquinaria real.
- Las entradas, salidas, zonas de combustible, buffers accesibles y direcciones de transferencia deben comunicarse mediante formas, ubicación y señales visuales consistentes con la arquitectura logística.
- La decoración nunca debe ocultar conexiones, movimiento, bloqueos ni el estado operativo de una máquina.
- Una máquina aislada y esa misma máquina repetida en largas filas deben seguir siendo fáciles de identificar.

### 3.3 Rocas, minerales y vegetación

- Las rocas y formaciones geológicas utilizarán masas grandes y perfiles claros, compatibles con la estructura voxel del terreno.
- Las menas deberán diferenciarse del material circundante de forma reconocible; el brillo o el color no serán la única señal cuando la iluminación cambie.
- Las plantas y árboles podrán tener geometría submétrica y siluetas más orgánicas o facetadas, pero se construirán con grupos de formas grandes y controladas, no con hojas o partículas diminutas en exceso.
- Cada bioma futuro podrá tener su propia paleta y silueta vegetal. No se fija todavía el aspecto definitivo del primer planeta ni de todos sus biomas.

## 4. Color, materiales e iluminación

### 4.1 Color

Se utilizará color por función:
- El entorno natural tendrá paletas propias, legibles y controladas; debe dejar espacio visual para que destaquen el robot y las instalaciones.
- Los amarillos/naranjas del robot representan su armadura industrial en la hoja conceptual.
- Grafito y grises diferencian estructura, articulaciones y metal.
- Azul/cian se reservará principalmente para indicadores, energía o estados activos, no como decoración luminosa constante.
- Las máquinas podrán tener acentos de categoría, pero se definirá una codificación común antes de diseñar muchas familias.

No se fijan todavía valores RGB/HEX, colores definitivos de menas, especies vegetales ni una paleta completa de biomas. Se concretarán con la primera escena, verificando contraste en la pantalla real.

### 4.2 Materiales

La apariencia general será estilizada, limpia e ilustrada:
- Materiales mate o semimate como base.
- Reflejos metálicos controlados en piezas funcionales.
- Bordes ligeramente biselados donde ayuden a separar planos y captar luz.
- Variación superficial amplia y sutil en lugar de ruido, arañazos y manchas por toda la superficie.
- Transparencia, superficies emisivas y efectos especiales solo cuando comuniquen una función o aporten lectura.

No se exige que todo sea sin texturas ni que todo utilice materiales físicamente realistas. Se escogerá la técnica más sencilla que mantenga el resultado visual coherente y funcione en Android.

### 4.3 Iluminación

- La iluminación debe permitir leer terreno, robot y maquinaria sin depender de un bloom intenso.
- El ambiente natural dará profundidad y atmósfera, pero no oscurecerá las piezas funcionales ni confundirá los recursos.
- Las luces de trabajo, indicadores y emisivos tendrán propósito visual.
- Se limitarán las luces dinámicas con sombras y los efectos transparentes costosos; su necesidad se probará en el dispositivo objetivo.
- La escena debe seguir siendo legible tanto con luz exterior como cerca de máquinas y dentro de instalaciones.

## 5. Animación y efectos

- El movimiento del robot será mecánico, preciso y con peso; no tendrá movimientos orgánicos humanos innecesarios.
- Las transformaciones de módulos mostrarán una acción mecánica comprensible: despliegue, bloqueo en posición de trabajo y retorno.
- Las máquinas comunicarán movimiento y estado con piezas funcionales visibles, no con vibración decorativa constante.
- La minería, la tala, la perforación y las transferencias usarán efectos estilizados breves, de formas legibles y con duración contenida.
- Las partículas, luces y transparencias deberán reforzar la lectura del evento sin llenar la pantalla de ruido.

## 6. Requisitos de producción y Android

Esta dirección visual debe poder producirse de manera incremental y funcionar en el renderizador Mobile ya elegido para el prototipo.

- Favorecer siluetas y materiales compartidos, componentes reutilizables y conjuntos de materiales controlados.
- Evitar que cada pequeño objeto requiera un shader exclusivo o una textura de alta resolución.
- Mantener opacas las superficies siempre que la transparencia no aporte una función real.
- Utilizar LOD de malla y rangos de visibilidad/HLOD cuando la distancia permita simplificar objetos o agrupar conjuntos; Godot permite sustituir árboles, edificios o grupos de objetos por representaciones más económicas.
- Evaluar oclusión en interiores industriales y espacios donde paredes y estructuras oculten una parte significativa de la escena; no activarla a ciegas en zonas abiertas si el coste de CPU no compensa.
- Medir luces, sombras, efectos y materiales en escena real. El renderizador Mobile está diseñado para GPU móviles, pero tiene limitaciones de ancho de banda y de procesamiento que desaconsejan acumular efectos de escritorio sin probarlos.
- La referencia física disponible es el Samsung SM-A035M con Mali-G57 y pantalla 1600 × 720. El resultado visual debe revisarse en ese dispositivo, no solo en capturas de escritorio.

El benchmark anterior mantiene **70 % + MSAA 2×** como referencia inicial de rendimiento, no como ajuste gráfico definitivo. La primera escena representativa deberá permitir juzgar la calidad y el coste reales antes de elegir resolución 3D o antialiasing final.

## 7. Primera prueba visual jugable

La primera prueba no será un bioma completo ni una demostración de arte final. Será una escena pequeña, deliberadamente representativa, con:
- Un área de terreno voxel de prueba, aproximadamente 16 × 16 m, usando bloques de 1 m³.
- Un pequeño desnivel o corte de excavación para comprobar que la forma voxel se lee bien.
- Una formación rocosa y una muestra de mineral visible.
- Una planta o árbol de silueta clara.
- El robot de 1,85 m, visto en una hoja de vistas/turnaround y colocado en el entorno para comprobar escala.
- La representación inicial de los módulos de taladro y tala.
- Un objeto o máquina industrial sencillo como prueba de contraste visual, sin exigir que toda la cadena industrial esté implementada.

La escena deberá comprobarse desde la cámara de primera persona y en vistas de referencia del modelo. En el teléfono se revisarán, como mínimo, lectura a corta distancia y reconocimiento de siluetas a una distancia mayor. El objetivo es detectar pronto si el terreno, el robot, los materiales y los elementos industriales parecen pertenecer al mismo juego.

### Criterios de aceptación de la prueba

1. El terreno se reconoce como voxel modificable y conserva la escala de 1 m³ por bloque.
2. El robot se percibe como un humanoide industrial de 1,85 m y mantiene una silueta clara.
3. El Módulo de minería y el módulo para la tala se entienden como módulos corporales; el taladro compacto y la herramienta de tala son sus formas funcionales desplegadas.
4. Las formas naturales y las máquinas contrastan sin parecer assets de juegos diferentes.
5. Las rocas y muestras de mineral se distinguen sin depender exclusivamente de efectos luminosos.
6. El resultado sigue siendo legible en la pantalla 1600 × 720 del SM-A035M.
7. La escena permite medir rendimiento y ajustar materiales, luces, LOD y efectos antes de ampliar contenido.

## 8. Qué no queda cerrado todavía

La aprobación de D-063 **no** decide por adelantado:
- Los tonos exactos de la paleta ni los colores de todos los biomas y minerales.
- El modelo final del robot, sus proporciones corporales exactas o la ubicación izquierda/derecha de cada módulo.
- El aspecto final de la cápsula, perforadora, horno, insertadores, divisor y demás máquinas.
- Las especies de vegetación, formas de depósitos y arquitectura de cada región.
- Los valores concretos de rugosidad, texturas, luces, sombras, bloom y antialiasing.
- Los tiempos de animación ni los efectos finales de cada acción.
- La interfaz artística definitiva.

Estos detalles se decidirán con evidencia de la primera prueba jugable y no deben bloquear la construcción de esa prueba.

## 9. Referencias de investigación

Las referencias siguientes informan principios de producción y lectura visual. No son plantillas para copiar diseños, paletas o assets.

- [Channel 3 Entertainment — Creating the Robot Factory Builder Game Foundry, 20 May 2026](https://80.lv/articles/channel-3-entertainment-on-creating-the-robot-factory-builder-game-foundry): lectura de fábricas en primera persona; dirección estilizada, limpia e ilustrada; contraste entre biomas y maquinaria robusta; siluetas y paletas de máquinas que se distinguen incluso en fábricas extensas.
- [Paul Pepera — The Art of Astroneer: Low Poly](https://blog.astroneer.space/p/the-art-of-astroneer-low-poly/): reducción deliberada de complejidad de producción; formas naturales más facetadas y módulos construidos más controlados. Se utiliza como precedente técnico, no como objetivo estético.
- [Unreal Engine — Inspired Space: Inside the Development of Astroneer](https://www.unrealengine.com/developer-interviews/inspired-space-inside-the-development-of-astroneer): importancia de formas grandes y masas de color legibles a distancia.
- [Godot 4.7 — Rendering architecture](https://docs.godotengine.org/en/4.7/engine_details/architecture/internal_rendering_architecture.html): características y restricciones relevantes del renderizador Mobile.
- [Godot 4.7 — Visibility ranges (HLOD)](https://docs.godotengine.org/en/4.7/tutorials/3d/visibility_ranges.html), [Mesh LOD](https://docs.godotengine.org/en/4.7/tutorials/3d/mesh_lod.html) y [Occlusion culling](https://docs.godotengine.org/en/4.7/tutorials/3d/occlusion_culling.html): herramientas que se evaluarán según el tipo de escena y la distancia.
