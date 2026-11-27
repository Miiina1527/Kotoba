# Kotoba · prototipo de traducción asistida

**Estado:** prototipo funcional en desarrollo; todavía no es Kotoba V1.0. Diseñado para Windows y tabletas Android, primero sin conexión. No requiere cuenta ni sincronización.

Además del editor bilingüe, ya incluye importación de segmentos, glosarios y memorias reutilizables, contexto visual, herramientas editoriales, exportación de guiones y respaldo/restauración de la biblioteca.

> **Validación:** además de las pruebas automatizadas y compilaciones de desarrollo, hay que comprobar cada versión en los dispositivos de destino y con archivos CAT reales de memoQ/Wordfast.

## Requisitos

- Flutter instalado y en `PATH` con **Dart >= 3.10**. Compruébalo con `flutter --version` y `flutter doctor`.
- Windows: Visual Studio con componente **Desktop development with C++** para ejecutar la aplicación nativa.
- Android: Android SDK configurado y una tableta física o emulador detectado por `flutter devices`.
- Conexión a internet solo para `flutter pub get` y herramientas de desarrollo. El funcionamiento de esta fase es local.

## Arranque en Windows (PowerShell)

Descomprime el ZIP y abre la carpeta **kotoba_starter** en PowerShell.

```powershell
cd ruta\a\kotoba_starter
flutter --version
flutter doctor
./bootstrap_windows.ps1
flutter run -d windows
```

En Windows, Flutter puede pedir soporte para enlaces simbólicos al resolver
plugins. Si aparece `Building with plugins requires symlink support`, activa
**Developer Mode** en Configuración de Windows (o ejecuta
`start ms-settings:developers`), vuelve a abrir la terminal y ejecuta de nuevo
el comando que falló.

Si la política de PowerShell impide ejecutar scripts, utiliza estos comandos individuales **sin cambiar la política de tu equipo**:

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run -d windows
```

Ejecuta `flutter create --project-name kotoba --platforms windows,android .` solo si realmente faltan `windows/` o `android/`; conserva antes cualquier cambio local de plataforma.

Para una tableta Android conectada (depuración USB habilitada):

```powershell
flutter devices
flutter run -d <ID_DE_TU_TABLETA>
```

**Importante:** el paquete incluye el scaffolding de Windows/Android y el archivo generado `kotoba_database.g.dart`. Ejecuta `flutter create` solo si esos directorios de plataforma faltan en tu copia. No selecciones una versión de Flutter con Dart anterior a 3.10.

Si cambias el esquema de `kotoba_database.dart`, incrementa `schemaVersion`, añade una migración y regenera Drift. El esquema actual es v9; falta automatizar una prueba real de upgrade desde v1.

## Compilaciones para pruebas

```powershell
flutter build apk --release
flutter build windows --release
```

El APK se genera en `build\app\outputs\flutter-apk\app-release.apk`. La
configuración actual lo firma con la clave de depuración: sirve para pruebas,
pero no para publicar en Google Play. Una instalación existente firmada con
otra clave no puede actualizarse directamente; antes de desinstalarla, exporta
un respaldo de la biblioteca.

En Windows, distribuye la carpeta completa
`build\windows\x64\runner\Release`, incluidos `kotoba.exe`, las DLL y `data`;
el ejecutable no funciona como archivo independiente. Los iconos de inicio usan
el sello de `assets\icons\kotoba_hanko.png`; cambiar el logo desde la interfaz
no modifica los iconos de Android o Windows.

## Funcionalidad implementada

1. Biblioteca local de proyectos y documentos, con búsqueda, edición y eliminación confirmada.
2. Editor bilingüe con guardado por segmento, historial, revisión, filtros, búsqueda, modo enfocado y atajos de teclado.
3. Importación TXT/CSV/TSV con vista previa, asignación de columnas, validación y deshacer.
4. División/fusión de segmentos con historial de operación y conservación de filas anteriores.
5. Glosarios y memorias compartidas, asociaciones/prioridades por proyecto, importación/exportación TSV y sugerencias aproximadas.
6. Imágenes PNG/JPG, ZIP/CBZ y PDF, regiones y vínculos visuales con segmentos, y superposición de traducción.
7. Propuestas de traducción, notas contextuales, módulos activables y colecciones narrativas con personajes, alias y relaciones.
8. Exportación de segmentos visibles a TXT/CSV/TSV con selección de campos.
9. Respaldo ZIP completo de biblioteca con hashes, incluidos los archivos visuales. La restauración valida el contenido y solo se permite sobre una biblioteca vacía.
10. Persistencia local Drift/SQLite con migraciones hasta esquema v9 y pruebas automatizadas.
11. Creación de proyectos en blanco, desde archivos visuales o desde una memoria de traducción. La memoria importada se vincula al proyecto y sus pares crean segmentos con traducciones en borrador.

En Android y Windows, el editor solicita la revisión ortográfica del sistema usando el
idioma de destino del proyecto, también en el modo compacto. Las marcas y
sugerencias dependen del corrector y de los diccionarios disponibles y activos
en el dispositivo; Kotoba no modifica el texto automáticamente. En Windows se
avisa si no hay diccionario disponible para el idioma del proyecto; instala el
paquete de idioma correspondiente en Windows. Para códigos sin región Windows
puede resolver una variante predeterminada. Se revisan segmentos de hasta
16.384 unidades UTF-16 y los marcadores CAT se excluyen de la revisión.

### Idioma de la interfaz

En la biblioteca, el botón de idioma permite elegir español o inglés y guarda
la preferencia en el dispositivo. La interfaz y los mensajes propios están
disponibles en ambos idiomas. Los nombres, traducciones y otros contenidos
guardados por el usuario no se traducen al cambiar la interfaz; tampoco se
modifican los títulos de documentos existentes. Los errores proporcionados por
el sistema operativo o bibliotecas externas pueden aparecer en otro idioma y se
conservan para facilitar el diagnóstico. El idioma de la interfaz no cambia el
idioma de destino utilizado por el corrector. Las cadenas traducibles están en
`lib/l10n` y se generan con `flutter gen-l10n`.

En teléfonos Android la interfaz se mantiene en vertical; las tabletas pueden
rotar. En las pantallas compactas, la navegación incluye una vista «Editor +
contexto» con ambos paneles visibles y divisibles mediante el separador. En
escritorio, el panel de globos/regiones del contexto visual se puede mostrar u
ocultar para dar más espacio a la página; cambiar o crear regiones ya no reinicia
el zoom de esa página.

### Etiquetas CAT y formatos de intercambio

En un documento vacío, «Importar XLIFF protegido» admite un subconjunto de
XLIFF UTF-8: XLIFF 2.0 con códigos inline individuales `ph`, contenedores `pc`/`mrk` y
pares `sc/ec` en un mismo segmento, o XLIFF 1.2 sin `seg-source` con códigos
`x`, `ph`, marcas `mrk`, contenedores `g` y pares `bpt/ept` y `bx/ex` con
`rid` explícito, incluidos los anidados y sin cruces, además de `it` aislados
con `pos`. Los `mrk` necesitan identificador; se admite como máximo un `mrk`
sin `mid` por segmento. Los subflujos `sub` se preservan sin editar dentro de
`ph`, `bpt`, `ept` e `it`; pueden contener texto traducible que no se muestra
ni se puede editar en el editor. La aplicación advierte y solicita confirmación
antes de importar archivos con estos subflujos. Al confirmar o exportar una traducción modificada, el contenido
de `mrk mtype="protected"` (1.2) o `mrk translate="no"` (2.0) debe coincidir
con el origen, incluidos los marcadores anidados. Un destino anterior distinto
se puede conservar sin cambios para no bloquear proyectos ya importados. La
protección de rangos anidados es conservadora: también impide cambiar contenido
interno marcado como traducible dentro de un rango no traducible.
No se admiten restricciones `canReorder` distintas
de `yes`. Los idiomas
`srcLang` y `trgLang` deben coincidir exactamente con los del proyecto. El límite
es 8 MB y 5.000 segmentos. Los códigos o estructuras inline no admitidos se
rechazan. Se permite seleccionar archivos MQXLIFF, TXLF y SDLXLIFF si cumplen
ese subconjunto, pero las extensiones propias de esos formatos no se han
certificado; valida el archivo exportado en la herramienta de origen.
La ampliación de compatibilidad y las pruebas con archivos reales de memoQ y
Wordfast quedan pendientes de recibir esos ejemplos.

El original se guarda con el proyecto y sus respaldos. Inserta cada tag desde
los botones del segmento; los pares de apertura y cierre deben quedar anidados.
No se permite modificar una parte del marcador, pero sí eliminarlo entero para
recolocarlo. Al confirmar o exportar se detectan tags faltantes, duplicados,
desconocidos o mal cerrados. Los borradores incompletos pueden guardarse y los
segmentos todavía sin traducción se conservan sin cambios en el original.
«Exportar XLIFF protegido» exporta el documento completo, no solo el filtro
visible, preservando la estructura XML y los metadatos ajenos a la traducción;
una traducción modificada vuelve al estado inicial. No se permite añadir,
dividir, fusionar, ignorar ni eliminar segmentos de ese documento. La memoria
automática no recibe estos segmentos para no mezclar tags de otros documentos.
Conserva una copia del original y comprueba el resultado en la herramienta de
destino; aún no se ha certificado interoperabilidad con otros CAT.

La opción habitual de importación de XLIFF y TMX sigue siendo **solo de
texto**: no conserva ni protege etiquetas inline, y sus códigos internos pueden
aparecer en el texto importado. La exportación habitual de XLIFF genera un
archivo nuevo de texto plano, no una reconstrucción del archivo original.

### Documentos paralelos para memorias

En «Recursos de traducción» → «Memorias», crea o abre una memoria y elige
«Alinear documentos TXT/DOCX/PDF». Selecciona primero el original y luego la
traducción; puedes combinar formatos. Los TXT deben estar en UTF-8. Cada
línea TXT o PDF, o párrafo DOCX no vacío se propone como una unidad y la aplicación
las empareja por orden: **esto no garantiza una alineación correcta**. Revisa
y marca cada par antes de importarlo. Puedes modificar el texto, insertar
espacios para desplazar unidades, unir una línea con la siguiente o dividirla
introduciendo un salto de línea. Para quitar una línea con texto se pide
confirmación; los pares incompletos no se importan.

La importación añade pares a la memoria elegida y omite duplicados exactos;
cancelar no modifica la memoria ni los archivos originales. Para obtener
sugerencias en el proyecto, activa la memoria compatible en la misma pestaña.
El límite es de 2 MB por TXT o 16 MB por DOCX/PDF (8 MB para el XML principal
descomprimido de DOCX), 5.000 unidades por archivo y 5.000 pares por importación.
Los PDF admiten hasta 500 páginas y 2.097.152 caracteres extraídos.
De DOCX se extraen párrafos del cuerpo y tablas, pero no formato, encabezados,
pies, notas, cuadros de texto ni imágenes; se muestra una advertencia antes de
continuar. Acepta o rechaza los cambios controlados en el documento antes de
importarlo. De PDF solo se extrae texto seleccionable: el texto de imágenes se
omite y el orden puede diferir del orden de lectura, especialmente en tablas o
columnas. Se indican las páginas sin texto seleccionable; incluso otras páginas
pueden contener texto en imágenes. Para documentos escaneados, usa OCR por otra
vía y revisa y exporta el texto antes de importarlo. Esta función no realiza
alineación semántica automática; revisa siempre el texto y su orden. Los
archivos originales no se modifican.

### Importación visual y OCR

La importación muestra sus etapas y, cuando se conoce, el número de página.
Después de añadir imágenes a un documento sin segmentos, Kotoba intenta reconocer
el texto y presenta una revisión antes de crear segmentos. Se puede cancelar la
revisión sin borrar las imágenes. Los documentos que ya tienen segmentos no se
modifican mediante esta extracción automática.
Al importar un PDF nuevo con texto seleccionable, la aplicación permite elegir
entre ese texto y OCR; las páginas sin texto utilizable se procesan con OCR.
En PDFs mixtos, el texto incrustado puede omitir el texto de imágenes: elige OCR
si necesitas reconocerlo. Se conservan las coordenadas del texto en páginas
sin rotación; en páginas rotadas el texto se importa sin ubicación visual.
En la revisión se pueden agrupar líneas similares de forma opcional y deshacer
la agrupación antes de realizar otras ediciones. Es necesario revisar el orden y
el resultado, especialmente en formularios, tablas y columnas. Los PDFs importados antes de esta versión deben
volverse a importar para disponer de su texto incrustado.
En la revisión, el botón «Unir con el segmento anterior» permite reconstruir
párrafos a partir de líneas de una misma página. Si ambas líneas tienen
coordenadas, el área visual del segmento unido abarca las dos; de lo contrario,
queda sin área automática. Los errores de todas las páginas se pueden desplegar.

El OCR está disponible en Windows y Android. En Windows es necesario instalar
el idioma y su capacidad de reconocimiento de texto en la configuración del
sistema. El resultado depende de la legibilidad, el idioma y el motor OCR; el
texto de manga, especialmente el vertical, puede requerir correcciones o no
detectarse. Se distinguen las páginas sin texto de los errores del motor y se
muestran los errores de páginas y los resultados parciales. Si un documento ya
tiene segmentos, la extracción automática no lo modifica; el visor lo indica.
En Android release, las reglas de R8 conservan los registradores que ML Kit
descubre dinámicamente; mantén estas reglas al cambiar la configuración de
compilación. El OCR debe comprobarse en un dispositivo real tras cada cambio
de dependencias o de optimización.
Los límites actuales son 128 MB por archivo, 1.000 páginas, 50 MB por página y
512 MB en páginas descomprimidas. Los archivos que superen estos límites deben
dividirse antes de importarlos.

En pantallas compactas, el visor visual alterna entre la página y «Globos y
segmentos», para evitar que la lista reduzca el tamaño de la imagen. Los
controles del editor se pueden desplazar verticalmente.

En el visor, «Exportar PDF visual» crea un PDF nuevo a partir de un rango de
páginas y superpone las traducciones vinculadas, incluso si la superposición
está oculta en pantalla. El original y el proyecto no se modifican. Las páginas
son imágenes: no se conservan texto seleccionable, enlaces ni capas, y el
tamaño físico puede cambiar. Las traducciones sin región no se incluyen.
El fondo automático puede tapar dibujos o dejar visible texto original; revisa
cada página y no lo uses para ocultar información confidencial. La aplicación
avisa si detecta texto que no cabe, aunque formas irregulares también pueden
recortarlo sin que se detecte.

Para limitar el uso de memoria se admiten hasta 12 millones de píxeles por
página, 20 millones por rango y 96 MB de imágenes renderizadas. Si se supera un
límite, exporta el documento en rangos más pequeños; una página individual
demasiado grande necesita reducirse y volverse a importar. El uso de memoria
real depende del dispositivo y estos límites no garantizan la exportación en
todos los teléfonos.

Para seleccionar globos irregulares, activa «Dibujar region» y «Forma libre»
y traza el contorno sobre la imagen. La selección se cierra al soltar y se
puede vincular a segmentos como una región rectangular. Para corregir un
contorno libre, abre «Globos y segmentos» en pantallas compactas y elige
«Editar contorno». Toca o arrastra un punto para seleccionarlo o moverlo;
puedes añadir un punto después del seleccionado o eliminarlo. Activa «Navegar»
para acercar y desplazar la imagen y desactívalo para continuar editando.
Guardar conserva los vínculos a segmentos; cancelar descarta los cambios.
Los contornos con más de 250 puntos no muestran todos los marcadores para
mantener la vista legible: toca cerca del borde para seleccionar un punto.
La edición de puntos solo está disponible para regiones de forma libre.

Para usar «Lazo magnético», activa «Dibujar region», selecciona «Lazo
magnético» y espera a que se prepare la página; después arrastra cerca del
borde del globo y suelta para cerrar el contorno. El ajuste busca contraste
local, no reconoce globos automáticamente: en bordes tenues sigue el trazo
manual y puede confundirse con letras u otros dibujos. Revisa y corrige el
resultado con «Editar contorno». El análisis es local, se prepara para la
página seleccionada y admite imágenes de hasta 12 millones de píxeles y
50 MB. Al cambiar de página, vuelve a activar el lazo. Para imágenes con
orientación incompatible, o si falla el análisis, utiliza «Forma libre».

## Pendiente antes de V1.0

- Paquetes `.catproj` independientes e importación portable de proyectos con recuperación de referencias.
- Prueba automatizada de migración desde esquema v1 y pruebas de rendimiento/corpus grande.
- Completar la robustez de guardado y recuperación ante fallos de IO, cierre abrupto y suspensión.
- Revisar accesibilidad y rendimiento, y probar físicamente Windows y tableta Android.
- Sincronización, colaboración y traducción automática quedan fuera de V1.0.

**Precaución:** la restauración solo se puede hacer en una biblioteca vacía. Esta versión admite respaldos de los esquemas v6, v7, v8 y v9; los demás requieren una versión compatible. Mantén una copia externa del archivo de respaldo; eliminar un proyecto sigue siendo definitivo.

## Estructura

```text
lib/
  main.dart
  app/
    kotoba_app.dart                 # tema y MaterialApp
    router.dart                     # rutas GoRouter
  core/
    database/kotoba_database.dart   # esquema y migraciones Drift; g.dart generado
    providers/providers.dart        # wiring Riverpod
    widgets/status_badge.dart
  features/
    projects/data/project_repository.dart
    projects/presentation/...
    editor/domain/segment_status.dart
    editor/data/document_repository.dart
    editor/data/segment_repository.dart
    editor/presentation/...
test/
  *_test.dart                       # pruebas de repositorios y widgets
QA_CHECKLIST.md                      # casos de prueba para tester
bootstrap_windows.ps1               # crea plataformas, instala y verifica
```

### Decisiones de diseño

- **Monolito modular:** código por funcionalidades y widgets compartidos.
- **Drift:** persistencia nativa local (`drift_flutter`) con integridad referencial en SQLite.
- **Riverpod:** dependencias y consultas reactivas mediante streams.
- **Versiones:** cada confirmación posterior a una edición crea una nueva versión. La revisión apunta a una versión concreta.
- **Editabilidad:** el borrador se almacena en el segmento y la última versión confirmada se conserva por separado.
- **Cuidado con autoguardado:** cada segmento guarda con debounce y serializa escrituras, pero un cierre abrupto puede ocurrir antes de completar una operación pendiente. Se necesita QA del ciclo de vida.
- **Respaldo:** los archivos ZIP llevan hashes por archivo y su restauración no sobrescribe una biblioteca existente.
- **Memoria de traducción:** la confirmación actualiza contribuciones vigentes en la misma transacción, conservando el historial y las variantes.

## Flujo de desarrollo y pruebas

- Tú: código, revisión de esquemas y migraciones, integración y corrección de fallos.
- Tu compañera: ejecutar `QA_CHECKLIST.md`, registrar problemas con plataforma, build, pasos, esperado, observado y captura.
- Antes de cada entrega: `dart format lib test`, `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze` y `flutter test`.

Los escenarios manuales están en `QA_CHECKLIST.md`. Usa `dart format lib test`, `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze` y `flutter test` antes de entregar cambios.
