# Evaluación y selección técnica del motor — Deepstar Foundry

> **Fecha de evaluación:** 10 de diciembre de 2026  
> **Estado:** base aprobada; primera escena arranca en CI y APK Android ARM64 exportado; prueba en dispositivo físico pendiente.  
> **Decisión relacionada:** D-056.  
> **Objetivo:** empezar a construir y validar el mundo y el personaje de Deepstar Foundry en Android sin convertir la selección del motor en otra fase indefinida.

---

## 1. Decisión actual

Se aprueba como base del primer prototipo:

- **Motor:** Godot Engine 4.7.2-stable, distribución oficial.
- **Voxel:** Voxel Tools 1.7 GDExtension, fijado al tag de GitHub `v1.7x` (no a `master` ni a compilaciones de desarrollo).
- **Plataforma de validación:** Android ARM64.
- **Alternativa de respaldo:** Unity 6.7 LTS con URP y una solución voxel propia o una dependencia que supere la misma prueba técnica.

Esta es una elección para el prototipo inicial, **no una promesa de que Godot será el motor definitivo de producción**. Se conservará únicamente si supera las pruebas de integración, terreno editable, persistencia, exportación y rendimiento en Android.

La edición elegida de Voxel Tools es GDExtension porque proporciona bibliotecas Android ARM64 de editor y exportación dentro de un paquete que puede añadirse a Godot oficial. Aunque tiene menos historial de pruebas que el módulo integrado, reduce el riesgo de tener que compilar nuestro propio Godot y nuestras propias plantillas Android antes de poder probar el juego.

## 2. Versiones fijadas y motivo

### Godot 4.7.2-stable

La página oficial de Godot identifica 4.7.2 como versión estable, publicada el 18 de agosto de 2026. Godot 4.8 se encuentra en fase Release Candidate al 10 de diciembre de 2026; no se utilizará una RC como base del primer prototipo.

Godot 4.7.2 ofrece compilación oficial para Android y plantillas de exportación Android.

Fuente:
- https://godotengine.org/download/archive/4.7.2-stable/
- https://godotengine.org/download/archive/

### Voxel Tools 1.7 GDExtension

El repositorio publica:
- `v1.7`: compilación personalizada de Godot 4.7.2 que integra Voxel Tools como módulo.
- `v1.7x`: paquete GDExtension 1.7 para Godot 4.5 o posterior.

El paquete GDExtension declara compatibilidad mínima 4.4.1 y contiene bibliotecas de editor y plantillas de exportación para Android ARM64 y Android x86_64. Godot 4.7.2 está dentro del rango anunciado.

La documentación oficial del proyecto indica que la edición GDExtension está menos probada que la edición integrada y que no incluye FastNoise2. No dependemos de FastNoise2 en el primer prototipo: la generación inicial puede utilizar VoxelGeneratorGraph/FastNoiseLite u otra fuente determinista disponible.

**Regla de dependencia:** fijar el proyecto al tag `v1.7x`. No actualizar automáticamente a `master` ni a una build de Actions. Un cambio de versión requiere prueba de regresión del prototipo.

Fuentes:
- https://github.com/Zylann/godot_voxel/releases/tag/v1.7
- https://github.com/Zylann/godot_voxel/releases/tag/v1.7x
- https://voxel-tools.readthedocs.io/en/latest/getting_the_module/
- https://github.com/Zylann/godot_voxel/issues/442

## 3. Por qué GDExtension y no el módulo integrado

| Aspecto | Módulo integrado | GDExtension 1.7 |
|---|---|---|
| Madurez declarada | Es la edición histórica principal | Menos probada por su mantenedor |
| Motor | Requiere una compilación personalizada de Godot | Usa Godot oficial |
| Android | No hay plantilla Android precompilada en la matriz de builds del módulo revisada; habría que compilarla | Incluye bibliotecas editor y exportación Android ARM64 |
| Exportación | Requiere usar plantillas personalizadas con el módulo | Utiliza las plantillas oficiales de Godot |
| C# | Necesita SDK personalizado para exponer clases nuevas del módulo | Las clases de la extensión no tienen API C# fuertemente tipada; se recurre a llamadas reflectivas |
| Riesgo principal | Complejidad de mantener y compilar motor y plantillas | Estabilidad y madurez de la extensión |

La documentación explica que el módulo es la vía principal histórica, pero que no todas las combinaciones de editor y plantilla están disponibles de forma precompilada. La matriz de compilación examinada para la rama 1.7 produce compilaciones de módulo para Windows, Linux y macOS, no para Android. En cambio, la matriz GDExtension sí compila Android ARM64 y x86_64, para editor y plantilla de exportación.

Por ello, GDExtension es la ruta inicial más pragmática para Android. Si aparece un error reproducible que bloquee una función esencial, se evaluará compilar el módulo y las plantillas Android o pasar a Unity.

Fuentes:
- https://voxel-tools.readthedocs.io/en/latest/getting_the_module/
- https://github.com/Zylann/godot_voxel/blob/v1.7x/.github/workflows/extension_builds.yml
- https://github.com/Zylann/godot_voxel/blob/v1.7x/.github/workflows/linux.yml
- https://github.com/Zylann/godot_voxel/blob/v1.7x/.github/workflows/windows.yml
- https://github.com/Zylann/godot_voxel/blob/v1.7x/.github/workflows/macos.yml

## 4. Configuración inicial del proyecto

Estas son elecciones de implementación para el prototipo; no todas son decisiones permanentes del juego:

- **Lenguaje inicial:** GDScript. Evita las limitaciones actuales de C# al acceder a clases de GDExtension y permite iterar rápidamente. El código de alto coste que resulte necesario podrá ejecutarse dentro del módulo nativo de Voxel Tools o de extensiones propias.
- **Renderizador inicial:** Mobile. Es el renderizador que Godot selecciona por defecto para móviles y utiliza Vulkan. Se probará Compatibility como alternativa cuando sea necesario ampliar compatibilidad con dispositivos OpenGL ES.
- **Generación inicial:** CPU. No se hará depender la primera versión de la generación por GPU; la documentación de VoxelTerrain indica que el modo de generación GPU requiere Vulkan y un generador compatible.
- **Terreno inicial:** `VoxelTerrain` + `VoxelMesherBlocky` + `VoxelBlockyLibrary`, con modelos de cubo y un catálogo temporal muy pequeño.
- **Chunks:** la unidad de datos documentada es 16 × 16 × 16 voxels. Se compararán mallas de 16 y 32 voxels de lado; 32 puede reducir coste de renderizado, pero hace más costosas las actualizaciones.
- **Dependencias:** mantener las bibliotecas del plugin y su versión fijadas; no adoptar otras extensiones hasta que una necesidad del prototipo lo justifique.

Fuentes:
- https://docs.godotengine.org/en/4.7/about/list_of_features.html
- https://docs.godotengine.org/en/4.7/about/system_requirements.html
- https://voxel-tools.readthedocs.io/en/latest/blocky_terrain/
- https://voxel-tools.readthedocs.io/en/latest/api/VoxelTerrain/
- https://voxel-tools.readthedocs.io/en/latest/getting_the_module/

## 5. Riesgos técnicos detectados

### 5.1 Mallas de bloques y rendimiento

`VoxelMesherBlocky` combina modelos por chunk y descarta caras ocultas, pero su documentación declara que no implementa greedy meshing. Esto puede crear más geometría y llamadas de dibujo que una implementación que agrupe caras coplanares.

**Respuesta:** medir primero. Si la geometría o el coste de reconstrucción de malla no cumplen el presupuesto Android, comparar un mesher alternativo/greedy manteniendo la representación lógica del terreno separada de su malla visual. No escribir un mesher propio antes de obtener medidas.

Fuente: https://voxel-tools.readthedocs.io/en/latest/blocky_terrain/

### 5.2 Mundo de 30.000.000 de metros de radio

Godot documenta que los vectores de precisión simple solo pueden representar todos los enteros hasta ±16.777.216; para un juego en primera persona recomienda mantenerse aproximadamente dentro de unos pocos miles de metros del origen para evitar artefactos visibles y fallos físicos.

La frontera aprobada de Deepstar Foundry está a unos 30.000.000 de bloques. No se utilizarán posiciones globales de escena en coma flotante simple para representar directamente todo el mundo.

**Arquitectura que debe probarse:** coordenadas globales enteras para mundo, chunks y persistencia; transformaciones locales cercanas al jugador; desplazamiento controlado del origen (origin shifting). El mapa estratégico consultará los mismos datos persistentes sin exigir que el terreno distante permanezca cargado o renderizado.

El prototipo inicial debe demostrar una prueba de teletransporte lógico a una coordenada distante, manteniendo física/renderizado locales estables y conservando la identidad y las modificaciones de la región.

Fuente: https://docs.godotengine.org/en/4.7/tutorials/physics/large_world_coordinates.html

### 5.3 Alcance de visualización y streaming

`VoxelTerrain` carga y descarga bloques alrededor de sus visualizadores, pero utiliza resolución constante. Su distancia de visualización predeterminada es 128 y la propiedad tiene un máximo documentado de 512 en las condiciones descritas por la API. Esto es suficiente para probar terreno cercano; no significa que sea apropiado renderizar el planeta completo.

El primer prototipo se centrará en regiones cercanas y deterministas. La visualización estratégica de largas distancias se abordará mediante el escáner y una representación de mapa, no cargando todos los voxels.

Fuentes:
- https://voxel-tools.readthedocs.io/en/latest/overview/
- https://voxel-tools.readthedocs.io/en/latest/api/VoxelTerrain/

### 5.4 Compatibilidad de renderizado

Mobile usa Vulkan; Compatibility utiliza OpenGL ES y es más apropiado para dispositivos móviles de gama baja o más antiguos. Los requisitos mínimos de Android también difieren entre ambos renderizadores.

**Respuesta:** probar Mobile primero y Compatibility como comparación. La versión del sistema Android y el nivel de GPU mínimos de lanzamiento no se declararán hasta escoger dispositivos representativos y medirlos.

Fuente: https://docs.godotengine.org/en/4.7/about/system_requirements.html

### 5.5 Dependencia nativa

Una GDExtension nativa puede fallar por ABI, arquitectura o compatibilidad del binario. Se probarán como mínimo la carga en el editor de escritorio, la exportación Android ARM64 y la apertura/ejecución del APK en dispositivo real. Se conservará el archivo binario exacto utilizado para cada build.

## 6. Primer prototipo técnico: alcance y orden

El prototipo no será todavía el juego completo ni una demostración artística. Debe retirar los riesgos fundamentales de la tecnología y producir una primera experiencia reconocible.

### P0 — Proyecto y dependencia

1. Crear un proyecto Godot 4.7.2 oficial.
2. Instalar exactamente Voxel Tools GDExtension `v1.7x`.
3. Abrir el proyecto y confirmar que las clases voxel aparecen sin errores de carga.
4. Crear una exportación Android ARM64 vacía con la extensión incluida.
5. Instalar y ejecutar el APK en un teléfono real.

**Criterio:** el editor carga la extensión sin errores; el APK instala, arranca y confirma la carga de las clases nativas en Android ARM64.

### P1 — Personaje provisional y cámara

1. Crear un `CharacterBody3D` con una cápsula de colisión provisional.
2. Respetar la altura de referencia aprobada del robot: 2 metros.
3. Incorporar cámara en primera persona, colisión con el suelo, gravedad, caminar, saltar y mirar alrededor.
4. Probar teclado/ratón para depuración y controles táctiles para Android.

**Criterio:** el personaje se mueve de forma estable en escritorio y Android, sin atravesar el terreno ni perder el control de cámara.

### P2 — Terreno voxel cúbico

1. Crear un `VoxelTerrain` con `VoxelMesherBlocky`.
2. Crear una biblioteca mínima: aire, suelo, roca y un bloque de mena de prueba.
3. Generar un terreno pequeño y determinista, incluyendo superficie y volumen subterráneo.
4. Cargar y descargar regiones alrededor de un `VoxelViewer`.
5. Comparar malla 16 y 32 y registrar tiempos de generación, memoria, número de bloques/mallas y estabilidad.

**Criterio:** el terreno aparece correctamente, los bloques tienen colisión y el streaming no genera pérdidas ni bloqueos.

### P3 — Excavación y persistencia

1. Lanzar un raycast desde la cámara.
2. Identificar el voxel objetivo y retirar un bloque de prueba.
3. Confirmar actualización visual y de colisión.
4. Guardar la modificación, descargar la región, volver a cargarla y comprobar que sigue excavada.

**Criterio:** la edición del terreno es persistente, determinista y no se revierte después de descargar/cargar.

### P4 — Escala del mundo y medición móvil

1. Verificar coordenadas globales enteras y posiciones locales.
2. Probar rebase del origen y una región alejada del centro.
3. Medir CPU, GPU, memoria, tiempos de generación y reconstrucción de malla, estabilidad y temperatura en Android.
4. Repetir la prueba con las configuraciones de renderizado que sean compatibles.

**Criterio:** no hay artefactos de precisión, pérdida de modificaciones, cierres ni crecimiento de memoria sin control durante una sesión sostenida. Los objetivos numéricos de FPS y dispositivo mínimo se fijarán después de identificar los teléfonos representativos.

## 7. Condiciones para conservar o descartar la ruta

Se conserva Godot + Voxel Tools si:
- la extensión carga de manera reproducible en el editor y en Android ARM64;
- es posible generar, editar, colisionar, guardar y recargar terreno cúbico;
- el streaming funciona sin errores críticos;
- el rendimiento medido permite avanzar hacia una experiencia 3D móvil;
- el problema de coordenadas globales puede resolverse con posiciones locales y desplazamiento del origen.

Se revisa la edición de Voxel Tools o se prueba el módulo integrado si:
- el GDExtension provoca cierres o incompatibilidades reproducibles;
- falta una API imprescindible o el rendimiento del binding no es aceptable;
- existe una diferencia funcional importante entre módulo y extensión.

Se activa la alternativa Unity si:
- no se logra estabilidad o exportación Android razonable;
- el coste de desarrollar o mantener las capacidades voxel que faltan supera el beneficio de permanecer en Godot;
- el primer prototipo no puede cumplir los criterios esenciales después de una prueba correctiva acotada.

No se cambiará de motor por un fallo aislado sin reproducirlo y clasificarlo. Tampoco se mantendrá un motor por apego si la evidencia demuestra que no es adecuado.

## 8. Qué no se va a construir todavía

Para evitar que la preproducción se vuelva interminable, el primer prototipo no intentará resolver de una vez:
- el planeta completo ni su representación desde el espacio;
- todos los biomas, minerales, vetas y capas geológicas;
- el modelo artístico final del robot;
- las máquinas, recetas y cadenas de fabricación completas;
- la red eléctrica, los fluidos, los vehículos o el multijugador;
- el mapa estratégico completo;
- la totalidad de sistemas del juego final.

Sí se preservará la dirección de los sistemas ya aprobados y se evitarán decisiones de prototipo que los contradigan.

## 9. Estado honesto

**Investigado y especificado:** versión del motor candidato, versión de Voxel Tools, ruta GDExtension, compatibilidad declarada Android ARM64, riesgos de mallas, límites de visualización, renderizado móvil, compresión de texturas y precisión numérica.

**Aprobado:** Godot 4.7.2 + Voxel Tools 1.7 GDExtension como base del primer prototipo, con Unity 6.7 LTS como respaldo (D-056).

**Implementado en el repositorio:** estructura del proyecto Godot, escena principal, autoload para inicialización de Voxel Tools, controlador provisional de primera persona, cápsula a escala de 2 metros, terreno cúbico de prueba, excavación por raycast, guardado SQLite, instalador del plugin fijado a `v1.7x`, preset Android ARM64 y GitHub Actions.

**Verificado en CI:**
- Godot 4.7.2 instala y ejecuta el smoke test de las clases nativas de Voxel Tools.
- La escena principal arranca en Linux sin errores de GDScript ni errores de runtime detectados por el flujo.
- La integración voxel genera un bloque sólido y otro de aire, excava un voxel y conserva la edición tras guardar y volver a cargar el terreno desde SQLite.
- El SDK/NDK y las plantillas oficiales Android de Godot se instalan correctamente.
- Se exporta un APK de depuración Android ARM64.
- El APK incluye la biblioteca nativa de Voxel Tools en `lib/arm64-v8a/`.
- El artefacto de CI se publica con el nombre `deepstar-foundry-prototype-android-arm64`.

**Todavía pendiente:**
- Instalar y ejecutar el APK en un teléfono Android ARM64 real.
- Confirmar visualmente que el terreno aparece y sus colisiones funcionan en ejecución móvil.
- Probar caminar, saltar, cámara táctil y excavación con controles reales.
- Excavar, cerrar/reabrir y comprobar que el bloque editado persiste en SQLite.
- Medir FPS, CPU, GPU, memoria, temperatura y estabilidad en dispositivos representativos.
- Probar streaming al alejarse y volver a una región editada.
- Probar coordenadas globales grandes y desplazamiento del origen; el mundo de radio de 30 millones todavía no está implementado en el prototipo.

La exportación valida el empaquetado y la presencia de la biblioteca nativa; no demuestra por sí sola que el APK funcione correctamente en un teléfono ni que el rendimiento sea suficiente. El enlace y el procedimiento de prueba física están en `docs/PROTOTYPE_TESTING.md`.


---

## 10. Fuentes oficiales y técnicas

- Godot 4.7.2 stable: https://godotengine.org/download/archive/4.7.2-stable/
- Archivo de versiones Godot: https://godotengine.org/download/archive/
- Godot 4.7 — requisitos de sistema: https://docs.godotengine.org/en/4.7/about/system_requirements.html
- Godot 4.7 — renderizadores: https://docs.godotengine.org/en/4.7/about/list_of_features.html
- Godot 4.7 — exportar a Android: https://docs.godotengine.org/en/4.7/tutorials/export/exporting_for_android.html
- Godot 4.7 — coordenadas de mundos grandes: https://docs.godotengine.org/en/4.7/tutorials/physics/large_world_coordinates.html
- Voxel Tools 1.7 módulo integrado: https://github.com/Zylann/godot_voxel/releases/tag/v1.7
- Voxel Tools 1.7 GDExtension: https://github.com/Zylann/godot_voxel/releases/tag/v1.7x
- Voxel Tools — obtención e instalación: https://voxel-tools.readthedocs.io/en/latest/getting_the_module/
- Voxel Tools — terreno cúbico: https://voxel-tools.readthedocs.io/en/latest/blocky_terrain/
- Voxel Tools — VoxelTerrain: https://voxel-tools.readthedocs.io/en/latest/api/VoxelTerrain/
- Voxel Tools — visión general: https://voxel-tools.readthedocs.io/en/latest/overview/
- Voxel Tools — registro de cuestiones GDExtension: https://github.com/Zylann/godot_voxel/issues/442
- Unity 6.7 LTS: https://unity.com/blog/unity-6.7-lts-is-now-available
- Unity archive: https://unity.com/releases/editor/archive
