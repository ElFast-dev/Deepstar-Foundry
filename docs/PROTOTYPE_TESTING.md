# Prueba física del primer APK — Deepstar Foundry

> **Hito:** primer APK Android ARM64 generado por CI  
> **Fecha:** 10 de diciembre de 2026 (hora de Panamá)  
> **Motor:** Godot 4.7.2-stable  
> **Voxel:** Voxel Tools 1.7 GDExtension `v1.7x`  
> **Estado:** exportación y empaquetado aprobados; ejecución en teléfono físico pendiente.

---

## 1. Descargar el APK

GitHub Actions generó el artefacto:

- **Nombre:** `deepstar-foundry-prototype-android-arm64`
- **Tipo:** ZIP de artefacto que contiene el APK de depuración
- **Tamaño:** 31.528.081 bytes
- **Artefacto:** [Descargar desde GitHub Actions](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48680040180/artifacts/16471297658)
- **Ejecución:** [Ver las pruebas completas de CI](https://github.com/ElFast-dev/Deepstar-Foundry/actions/runs/48680040180)
- **Identificador del artefacto:** `16471297658`
- **SHA-256 del ZIP del artefacto:** `a098ecbdc178cdd98721ea7c9dd87b634d459c2c72b385773e991868835dd57b`

Descarga el ZIP, extráelo y localiza `deepstar-foundry-prototype-arm64.apk`.

El artefacto de GitHub Actions tiene una retención de 14 días. Si caduca, se puede generar de nuevo ejecutando el flujo de CI.

## 2. Qué se ha verificado antes de entregar el APK

GitHub Actions ha completado correctamente:

1. Instalación de Godot 4.7.2-stable y Voxel Tools GDExtension 1.7x.
2. Registro de las clases nativas necesarias.
3. Inicio de la escena principal en Linux sin errores de GDScript ni errores de runtime detectados por la prueba.
4. Instalación del SDK, NDK y plantillas oficiales Android.
6. Exportación del APK de depuración Android ARM64.
7. Inspección del APK y confirmación de la biblioteca nativa de Voxel Tools en `lib/arm64-v8a/`.

La biblioteca que aparece en el APK es la variante de depuración de Android ARM64, coherente con el preset `--export-debug`.

Esto demuestra que el paquete se genera y contiene la extensión nativa. **No demuestra todavía que el APK funcione correctamente en un teléfono físico ni que el rendimiento sea suficiente.**

## 3. Instalación

1. Usa un teléfono Android con arquitectura **ARM64**.
2. Copia el APK al teléfono e instálalo.
3. Android puede pedir permiso para instalar aplicaciones desde el origen usado para abrir el archivo. Autoriza ese origen solo para esta instalación de prueba.
4. Abre Deepstar Foundry — Technical Prototype.

Es un APK de depuración, no una versión de Google Play ni una compilación de lanzamiento.

La clave de firma de CI es temporal. Si ya instalaste una compilación anterior de este prototipo y Android rechaza actualizarla por una firma diferente, desinstala la versión anterior y luego instala el APK nuevo. Esto elimina también los datos locales de esa instalación anterior.

## 4. Qué contiene esta primera prueba

La escena es deliberadamente pequeña:

- Terreno plano provisional formado por cubos.
- Generación inicial en CPU.
- Un personaje provisional mediante una cápsula de 2 metros y una cámara en primera persona.
- Colisiones del terreno.
- `VoxelViewer` para solicitar regiones cercanas.
- Excavación de un bloque mediante raycast.
- Guardado de modificaciones en SQLite y autosalvado.

Todavía no contiene el planeta definitivo, montañas, cuevas, biomas, vetas minerales, perforadora, hornos, cintas ni fábricas. Esta build existe para validar la base técnica del mundo y del personaje.

## 5. Controles provisionales

### En Android

- **Moverse:** arrastrar sobre la mitad izquierda de la pantalla.
- **Mirar:** deslizar sobre la zona derecha superior.
- **Excavar:** tocar la zona derecha de la pantalla sin arrastrar, apuntando a un bloque dentro del alcance.
- **Saltar:** tocar la zona inferior derecha.

Los controles táctiles son provisionales y pueden cambiar tras probarlos.

### En escritorio

- **Movimiento:** W, A, S y D.
- **Mirar:** ratón.
- **Excavar:** clic izquierdo.
- **Liberar el ratón:** ESC.

## 6. Lista de comprobación física

Registra qué ocurre en cada punto; no des por aprobada una función solo porque la aplicación se abre.

- [ ] El APK se instala sin errores.
- [ ] El juego arranca y no se cierra inesperadamente.
- [ ] Se ve el cielo y el terreno cúbico.
- [ ] El personaje cae y queda apoyado sobre el suelo, sin atravesarlo.
- [ ] El desplazamiento táctil funciona.
- [ ] La cámara responde al deslizamiento.
- [ ] El salto funciona y el personaje vuelve a aterrizar.
- [ ] Un toque de excavación elimina el bloque apuntado.
- [ ] La colisión se actualiza después de excavar.
- [ ] La modificación se conserva después de guardar, cerrar y volver a abrir.
- [ ] La experiencia permanece estable durante varios minutos.
- [ ] No hay calentamiento excesivo, bloqueos ni caídas de rendimiento graves.

## 7. Datos que deben acompañar el resultado

Al evaluar el teléfono, registra:

- Modelo del dispositivo.
- Versión de Android.
- GPU, si el sistema la identifica.
- Si el juego arrancó, si el terreno apareció y si hubo cierres.
- Qué controles funcionaron y cuáles no.
- Si la excavación y la persistencia funcionaron.
- FPS aproximados o cualquier tirón visible, si se puede medir.

No fijaremos todavía un requisito mínimo de teléfono ni un objetivo definitivo de FPS. Primero necesitamos resultados de dispositivos reales.

---

## 8. Siguiente trabajo técnico tras la prueba

Con la experiencia física validada, el siguiente ciclo de desarrollo será:

1. Corregir los problemas encontrados en el personaje, los controles y las colisiones.
2. Sustituir el suelo plano de prueba por una generación de terreno cúbico más representativa.
3. Verificar persistencia de modificaciones y streaming de regiones.
4. Diseñar y probar coordenadas globales enteras y desplazamiento del origen.
5. Incorporar extracción manual y recogida de recursos.
6. Avanzar hacia el primer ciclo industrial cuando la base de mundo y personaje sea estable.

El prototipo debe crecer con resultados verificables y pruebas jugables, no con documentos que pospongan su construcción.
