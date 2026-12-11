# Flujo profesional de producción de arte — Deepstar Foundry

> **Estado:** propuesta técnica para producción, alineada con la dirección visual D-063 y las decisiones D-064/D-065.
> **Objetivo:** obtener modelos voxel industriales estilizados con buena silueta, profundidad, materiales y lectura a distancia, sin depender del hiperrealismo ni sobrecargar Android.
> **Motor:** Godot 4.7.2 + Voxel Tools 1.7 GDExtension (v1.7x).
> **Plataforma de validación:** Android; Samsung SM-A035M como dispositivo físico de referencia disponible.

## 1. Resultado visual que buscamos

Deepstar Foundry no debe parecer un conjunto de cubos lisos con luces pegadas. Tampoco debe convertirse en un juego semi-fotorrealista lleno de ruido superficial. El objetivo es una estética industrial estilizada, limpia e ilustrada, con volúmenes legibles y piezas que parezcan diseñadas para cumplir una función.

La profundidad visual debe proceder principalmente de:

1. **Silueta y proporción:** cada máquina, criatura vegetal, roca y herramienta se reconoce por su forma general.
2. **Construcción por planos y piezas:** carcasas, placas, marcos, uniones, soportes, conductos y mecanismos crean cambios de volumen.
3. **Bordes controlados:** biseles selectivos capturan luz y separan superficies, sin redondear todo el objeto.
4. **Materiales diferenciados:** metal pintado, metal estructural, goma, cerámica, roca, corteza, hojas y elementos energéticos se distinguen por color y respuesta a la luz.
5. **Iluminación y composición:** luz principal, relleno ambiental, sombras de contacto y acentos funcionales ayudan a leer los volúmenes.
6. **Jerarquía de detalle:** los detalles pequeños refuerzan el diseño, pero no sustituyen una silueta débil.

Una pieza solo recibe microdetalle cuando la forma primaria y las piezas secundarias ya funcionan. No utilizaremos óxido, arañazos, grunge, bloom o tornillos aleatorios para disimular un diseño básico.

## 2. Herramientas recomendadas

### 2.1 Blender — herramienta principal de modelado

**Recomendación:** utilizar Blender como herramienta de autoría 3D principal.

Blender permite crear y ajustar:
- Modelos hard-surface para el robot, perforadora, horno, cintas, insertadores, divisores y edificios.
- Modelos low-poly o facetados para rocas, cristales, troncos y ramas especiales.
- Piezas modulares reutilizables: paneles, juntas, soportes, pistones, tapas, rejillas, tuberías, bisagras y conectores.
- UVs, materiales, rigs, animaciones y hojas de referencia.
- Herramientas y scripts propios en Python para automatizar medidas, pivotes, nombres, exportaciones y comprobaciones.

Funciones especialmente útiles:
- **Bevel Modifier:** biselado no destructivo de bordes seleccionados por ángulo, peso o atributo. Permite ajustar el bisel sin destruir la geometría original.
- **Weighted Normal:** ayuda a conservar grandes planos visualmente limpios mientras los bordes biselados reciben reflejos controlados.
- **Geometry Nodes:** permite generar o distribuir elementos repetidos y variantes de manera procedural, por ejemplo rejillas, nervaduras, tornillos, paneles, ramas o agrupaciones de cristales.
- **Armatures y animación:** permiten construir el esqueleto mecánico del robot y animar despliegues de módulos, articulaciones y máquinas.

**Versión recomendada para iniciar la producción:** Blender 5.2.5 LTS por su ciclo de soporte LTS hasta julio de 2028. Blender 5.3.0 es la versión estable más reciente a fecha de esta revisión (11 de diciembre de 2026), pero no necesitamos adoptar inmediatamente una versión recién publicada si la LTS satisface el flujo. La versión se fijará y probará antes de automatizarla en CI.

No recomiendo comprar software de modelado ni complementos de pago en esta etapa.

### 2.2 Material Maker — herramienta opcional de materiales

Material Maker es una herramienta de código abierto para crear materiales PBR mediante nodos y exportarlos a Godot, Unity y Unreal.

La utilizaríamos cuando necesitemos materiales repetibles como:
- Metal pintado con variación amplia y sutil.
- Acero o aleaciones con rugosidad controlada.
- Roca, corteza, cerámica o superficies industriales.
- Variantes de material para distintas familias o biomas.

No será una dependencia obligatoria de cada asset. En muchos modelos será suficiente usar materiales compartidos del propio Godot y colores de vértice. Su herramienta experimental de pintura 3D no será el centro del pipeline.

### 2.3 Godot y Voxel Tools — integración, no sustitutos del modelado

Godot será el lugar donde comprobaremos la escala, la iluminación, el rendimiento, las animaciones y la lectura real en primera persona.

Usaremos formatos distintos según la clase de asset:
- **GLB/glTF:** escena completa de robot, maquinaria, edificios, piezas animadas y conjuntos que necesitan jerarquías o materiales PBR. GLB suele ser conveniente como archivo binario único.
- **OBJ/MeshResource:** modelos de una celda destinados a `VoxelBlockyModelMesh` de Voxel Tools. La documentación de Voxel Tools recomienda OBJ para este recurso porque Godot lo importa como malla, no como escena.
- **.blend:** fuente de trabajo editable. Podrá importarse directamente en el editor de Godot si Blender está instalado, pero el flujo de exportación de Android/CI no dependerá de que el dispositivo ejecute Blender.

No se utilizará OBJ para robots o máquinas con esqueleto y animaciones: OBJ no conserva rigging ni animación. Para esos assets se empleará glTF/GLB.

## 3. Dos flujos geométricos diferentes

La cuadrícula compartida no convierte todos los objetos en el mismo tipo de voxel.

### 3.1 Elementos naturales y piezas de una celda

Árboles, troncos, ramas, hojas grandes, cristales y variantes geológicas que formen parte del terreno voxel deben existir como tipos/modelos de celda dentro del sistema voxel.

Para las formas especiales se podrá utilizar `VoxelBlockyModelMesh`, pero cada modelo debe respetar las reglas de Voxel Tools:

- El origen del modelo debe estar en la esquina inferior de la celda.
- Los vértices deben mantenerse preferentemente dentro del rango 0..1 en cada eje.
- Hay que tener en cuenta que Blender usa Z como eje vertical y Godot usa Y.
- Las caras que deban ocultarse contra celdas vecinas tienen que coincidir exactamente con los límites de la celda de 1 × 1 × 1 m.
- Solo las caras correctamente alineadas con las caras de la celda pueden ser descartadas por el mesher.
- Los modelos repetidos deben mantenerse low-poly; una malla excesivamente compleja multiplicada por cientos o miles de celdas puede ser costosa.

Por tanto, un árbol no será un conjunto de mallas independientes pegadas para fingir que es voxel. Será una estructura de celdas de tronco, ramas y follaje, con modelos especiales para las celdas cuya forma lo necesite. La composición completa seguirá siendo un conjunto voxel real.

### 3.2 Máquinas, robot e instalaciones construibles

Una máquina completa no se debe introducir como un único voxel de terreno ni dividirse en cientos de voxels solo para que parezca detallada.

Se modelará como una escena 3D compuesta por piezas. Su colocación reservará un volumen entero de celdas de la cuadrícula universal aprobada por D-064; la geometría visible podrá ocupar solo parte de ese volumen y tener formas no cúbicas.

El sistema de construcción mantendrá separados estos conceptos:
- **Anclaje y huella reservada:** celdas ocupadas por la instalación.
- **Geometría visible:** carcasa y componentes que se renderizan.
- **Colisión física:** volúmenes que bloquean al robot o a otros objetos.
- **Puertos y conexiones:** puntos y direcciones logísticas propias de cada máquina.
- **Accesos funcionales:** zonas necesarias para que los insertadores, el robot o una interacción puedan trabajar.
- **Orientación:** rotación de yaw en pasos de 90 grados para las construcciones normales, según D-065.

Esta separación es una arquitectura recomendada para implementar las reglas ya aprobadas. La huella exacta, las máscaras de ocupación, las tolerancias de colisión, los apoyos y las zonas de acceso de cada familia se definirán con los diseños funcionales y sus pruebas. Una zona visualmente vacía no debe bloquearse sin motivo; de igual forma, la carcasa visible no debe ser la única fuente de verdad para detectar ocupación.

## 4. Cómo construir un asset para que no se vea plano

Cada asset se diseñará en tres niveles, siguiendo D-063.

### Nivel 1 — forma primaria

Define su identidad, proporción y función. Debe leerse incluso como una silueta negra sin materiales.

Ejemplos:
- **Perforadora:** base anclada, cuerpo vertical pesado y cabeza de perforación reconocible.
- **Horno:** cámara térmica dominante, base industrial, zona de combustible y salida de producto.
- **Insertador:** pedestal, brazo articulado, pinza y dirección de transferencia inequívoca.
- **Robot:** cabeza, torso, extremidades, mochila y proporciones mecánicas claras.
- **Árbol:** tronco principal, ramificación y copa con una silueta propia.

### Nivel 2 — construcción secundaria

Añade piezas que expliquen cómo está construido y cómo funciona:
- Placas de blindaje sobre una estructura portante.
- Marcos, soportes, anclajes y patas.
- Bisagras, pistones y juntas.
- Cubiertas desmontables, tolvas y conductos.
- Entradas y salidas, puertos de cinta, zonas de combustible y zonas de acceso.
- Separación visual entre carcasa, estructura y piezas móviles.

Cada pieza secundaria debe tener un motivo funcional o de lectura. No se añadirán paneles y tubos al azar.

### Nivel 3 — acentos

Pequeños elementos para cerrar el diseño:
- Indicadores de estado y luces de trabajo.
- Señales de advertencia, numeración y marcas de fabricante.
- Uniones, fijaciones y tornillos donde realmente ayuden.
- Emisivos limitados para energía o estado activo.
- Variaciones de borde o desgaste muy selectivas.

La prueba obligatoria será reducir mentalmente el asset a una miniatura: si pierde identidad al alejarse, hay que corregir la silueta o las masas de color antes de añadir más detalles.

## 5. Modelado hard-surface y lenguaje común

Para máquinas y robot se recomienda un enfoque hard-surface estilizado:

- Comenzar con volúmenes grandes y proporciones, no con tornillos.
- Separar carcasa exterior, estructura interna y mecanismos móviles.
- Usar biseles en aristas seleccionadas para captar luz; evitar biselar cada borde por igual.
- Usar Weighted Normal cuando ayude a mantener superficies grandes limpias.
- Combinar planos rectos con piezas cilíndricas, bisagras, tubos y articulaciones para romper la monotonía de los prismas.
- Reutilizar piezas de una misma familia, pero permitir que la silueta de cada máquina sea distinta.
- Diseñar los puertos logísticos y las zonas de servicio junto con el modelo, no como añadidos al final.

Los biseles no son un efecto decorativo universal. Su ancho dependerá de la escala de la pieza, de la cámara y de la distancia de lectura. Una arista diminuta no necesita geometría adicional si no produce un cambio visible en pantalla.

## 6. Materiales, color y superficie

El objetivo es una lectura ilustrada con respuesta física controlada.

### Materiales base

Se construirá una biblioteca pequeña y compartida:
- Metal pintado mate o semimate.
- Metal estructural oscuro.
- Metal funcional más reflectante, usado con moderación.
- Goma o material flexible.
- Superficie mineral/roca.
- Madera/corteza y follaje.
- Cristal o energía para usos específicos.

Cada material tendrá parámetros deliberados de color, metalicidad y rugosidad. No se asignará metalness alto a todo lo que sea gris ni emisión a todo lo azul.

### Texturas y variación

- Priorizar color de vértice y materiales compartidos en assets voxel cuando resulte suficiente.
- Para elementos complejos, usar UV y texturas de tamaño moderado.
- Considerar atlas y trim sheets para reutilizar bordes, franjas, paneles, rejillas y señales entre muchas máquinas.
- Evitar una textura única de alta resolución por máquina.
- Mantener variación superficial de gran escala y contraste moderado. El ruido fino repetido suele producir una imagen sucia y no añade información útil a distancia.

Material Maker será una ayuda para materiales procedurales concretos, no una excusa para aplicar ruido en cada superficie.

## 7. Iluminación y profundidad en Android

La escena debe mantener profundidad sin depender de efectos que el renderizador móvil no ofrece o que resulten demasiado costosos.

Propuesta inicial:
- Una luz direccional principal para el sol o iluminación exterior.
- Iluminación ambiental controlada por el entorno.
- Luces locales solo donde expliquen una función o una fuente de luz real.
- Emisión tenue y localizada para indicadores, energía y maquinaria activa.
- Sombras dinámicas reservadas para las fuentes que más aporten a la escena.
- LightmapGI/baked lighting donde sea apropiado para arquitectura estática y tras comprobar el coste de memoria.
- Oclusión de contacto mediante geometría, color de vértice o iluminación horneada cuando corresponda, en lugar de depender de SSAO.

El renderizador Mobile de Godot 4.7 no dispone de SSAO, SSIL o SSR. Por eso el arte debe tener volumen por su geometría, normales, materiales, sombras compatibles y composición, no por un filtro de pantalla que no estará presente en el móvil. Los decals y transparencias también se usarán de manera selectiva; cada elemento superpuesto debe justificar su coste.

La calidad se decidirá en el Samsung SM-A035M y en los dispositivos objetivo que se incorporen posteriormente. Las capturas de escritorio no serán criterio de aceptación suficiente.

## 8. Reutilización, variedad y rendimiento

Una fábrica puede contener cientos o miles de piezas similares. El diseño debe funcionar en primer plano y repetido en grandes instalaciones.

- Compartir materiales y texturas siempre que sea razonable.
- Instanciar piezas repetidas en lugar de duplicar datos de malla.
- Reutilizar una familia de componentes con variantes de tamaño, cubierta, color funcional o accesorios.
- Preparar LOD de malla para objetos que pierden detalle a distancia.
- Utilizar HLOD para representar grupos completos de máquinas o estructuras con mallas simplificadas a larga distancia, si las mediciones lo justifican.
- Mantener colisiones simples y separadas de la malla visible.
- Evitar luces dinámicas y transparencias innecesarias.
- Medir draw calls, memoria de texturas, triángulos, tiempo CPU/GPU y estabilidad térmica en escenas representativas.

No se fijarán límites arbitrarios de polígonos para todos los assets. El coste depende de cuántas veces se repite la pieza, el tamaño en pantalla, los materiales, la transparencia, las sombras y la carga total de escena. Un árbol de miles de instancias y una máquina única necesitan presupuestos diferentes.

## 9. Proceso repetible de producción

Cada asset seguirá esta secuencia:

1. **Ficha funcional:** para qué sirve, qué entradas/salidas tiene, cómo se conecta, qué partes se mueven y qué debe entender el jugador.
2. **Ficha espacial:** escala real, celdas de la cuadrícula que reserva, punto de anclaje, orientación y distancias de interacción.
3. **Referencias:** reunir imágenes de piezas reales o referencias visuales variadas, estudiar principios y diseñar una solución propia. No copiar un asset de otro juego.
4. **Pruebas de silueta:** crear varias masas sencillas en negro y seleccionar la que mejor comunica la función.
5. **Blockout:** construir una versión simple en Blender y probarla dentro de la escena con el robot de 1,85 m.
6. **Modelo final:** añadir piezas secundarias, biseles selectivos, mecanismos y componentes funcionales.
7. **Materiales:** aplicar la biblioteca común y comprobar color/contraste bajo varias condiciones de luz.
8. **Animación:** animar únicamente las partes necesarias para comunicar la función, el estado o la transformación.
9. **Exportación e integración:** GLB para escenas completas; OBJ/MeshResource para modelos voxel de celda conforme a Voxel Tools.
10. **Prueba de uso:** comprobar colocación, colisiones, puertos, accesos y visibilidad desde primera persona.
11. **Prueba de repetición:** colocar una sola máquina y luego una fila o grupo de muchas; revisar si el patrón resulta claro o monótono.
12. **Prueba Android:** revisar lectura a corta distancia y a distancia de fábrica en el teléfono de referencia; medir rendimiento.
13. **Aprobación visual:** conservar capturas de referencia y registrar cambios antes de cerrar el asset.

## 10. Automatización que podemos desarrollar para este proyecto

Además del modelado manual, conviene crear herramientas internas con Python para Blender y scripts de validación en Godot.

Automatizaciones propuestas:
- Crear colecciones y nombres estándar de objetos, materiales, colisiones y piezas móviles.
- Configurar escala métrica, pivote, origen y orientación antes de exportar.
- Generar volúmenes guía de cuadrícula de 1 m y visualizar las celdas reservadas por la máquina.
- Detectar objetos fuera del volumen reservado, pivotes mal ubicados y orientaciones no compatibles.
- Crear variantes de paneles, rejillas, tubos, soportes y piezas repetidas a partir de parámetros.
- Exportar vistas frontal/lateral/trasera, una vista de tres cuartos y una hoja de materiales.
- Exportar GLB u OBJ con nombres consistentes y comprobar que el archivo final existe.
- Ejecutar en Godot una escena de prueba que inspeccione escala, colisiones, puertos, celdas ocupadas y LOD.
- Capturar imágenes comparables de cada asset en un escenario neutro y en el planeta.

La automatización acelerará las tareas repetitivas y comprobará reglas. No sustituirá la decisión artística: la silueta, proporciones, distribución de masas y legibilidad deben revisarse de forma visual.

## 11. Primer asset de referencia

Antes de producir decenas de máquinas, se construirá un asset de referencia de calidad final —un **golden asset**— que establezca la calidad mínima de toda la familia industrial.

Recomiendo empezar con una máquina sencilla, pero con suficiente complejidad visual y funcional para validar:
- Huella de varias celdas y rotación de 90 grados.
- Carcasa y estructura portante.
- Al menos un mecanismo reconocible.
- Un puerto logístico claramente legible.
- Materiales compartidos, biseles y acentos.
- Colisión y volumen reservado independientes.
- Lectura en primer plano y repetida en una línea de fábrica.

Después se probará un asset natural voxel (árbol con tronco, ramas y follaje por celdas) para validar el flujo diferente de Voxel Tools. El robot se desarrollará con la misma biblioteca visual, pero con una etapa adicional de rig, animación de extremidades y despliegue de módulos.

El asset de referencia no se considerará terminado por verse bien en Blender: deberá verse bien dentro de Godot, desde la cámara real y en el dispositivo de referencia.

## 12. Estado y límites de esta guía

Esta guía fija el método de producción recomendado, no el diseño final de cada asset. No decide todavía:
- El aspecto final de la perforadora, horno, insertador, divisor, cintas o almacenes.
- Las dimensiones exactas y huellas en celdas de cada máquina.
- Los parámetros finales de materiales, biseles, luces, LOD o resolución de texturas.
- El presupuesto numérico final de geometría, draw calls, memoria o FPS.
- Las especies de árboles, rocas y biomas.
- El diseño final del robot ni su animación definitiva.

Esos parámetros se validarán con assets reales, capturas y mediciones, no mediante cifras universales inventadas de antemano.

## 13. Investigación y documentación técnica

- Blender 5.2 LTS: https://www.blender.org/releases/5-2/
- Blender 5.3: https://www.blender.org/releases/5-3/
- Blender Geometry Nodes: https://docs.blender.org/manual/en/latest/modeling/geometry_nodes/introduction.html
- Blender Modifiers: https://docs.blender.org/manual/en/latest/modeling/modifiers/introduction.html
- Blender Bevel Modifier: https://docs.blender.org/manual/en/4.5/modeling/modifiers/generate/bevel.html
- Blender Weighted Normal: https://docs.blender.org/manual/en/4.5/modeling/modifiers/normals/weighted_normal.html
- Blender glTF 2.0 export: https://docs.blender.org/manual/en/latest/addons/scene_gltf2.html
- Material Maker: https://www.materialmaker.org/
- Godot 4.7 — formatos 3D y Blender/glTF: https://docs.godotengine.org/es/4.x/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html
- Godot 4.7 — renderizadores: https://docs.godotengine.org/en/4.7/tutorials/rendering/renderers.html
- Godot 4.7 — limitaciones de renderizado 3D: https://docs.godotengine.org/en/4.7/tutorials/3d/3d_rendering_limitations.html
- Godot 4.7 — LOD: https://docs.godotengine.org/en/4.7/tutorials/3d/mesh_lod.html
- Godot 4.7 — HLOD: https://docs.godotengine.org/en/4.7/tutorials/3d/visibility_ranges.html
- Voxel Tools — Blocky terrains y modelos de malla por celda: https://voxel-tools.readthedocs.io/en/latest/blocky_terrain/
- Channel 3 Entertainment sobre la producción visual de Foundry (20 de mayo de 2026): https://80.lv/articles/channel-3-entertainment-on-creating-the-robot-factory-builder-game-foundry
- Paul Pepera, The Art of Astroneer: Low Poly: https://blog.astroneer.space/p/the-art-of-astroneer-low-poly/
- Game environment art with modular architecture, Entertainment Computing (2022): https://www.sciencedirect.com/science/article/pii/S1875952121000732
