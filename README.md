# Kotoba

Kotoba es un prototipo de traducción asistida que combina un editor bilingüe,
recursos lingüísticos y contexto visual. Está diseñado para trabajar localmente,
sin cuentas ni sincronización.

El proyecto está en desarrollo y todavía no es Kotoba V1.0. Sus plataformas
principales son Windows y Android; Linux y macOS cuentan con soporte inicial
pendiente de validación.

La versión web es experimental. Permite
guardar proyectos y archivos visuales en el navegador, importar imágenes y
PDF, y crear y restaurar respaldos que incluyen los archivos visuales. El OCR
de imágenes se ejecuta en el navegador con Tesseract.js; las imágenes no se
envían al servidor. Los PDF con texto seleccionable pueden importarse sin OCR.
La importación de TEX con archivos locales vinculados no está disponible en
el navegador.
No se aceptan modos de almacenamiento que puedan perder datos o causar
conflictos entre pestañas; en esos navegadores hay que usar la app nativa.
La política de privacidad permanece en la raíz de Pages y la aplicación se
publica en la subruta `/Kotoba/app/`. El almacenamiento del navegador puede
borrarse al limpiar los datos del sitio: exporta respaldos periódicamente.

Los archivos `web/sqlite3.wasm` y `web/drift_worker.js` proceden de la release
`drift-2.35.3`; deben actualizarse juntos al actualizar Drift.

Para compilar la web con OCR, ejecuta `bash tool/prepare_web_ocr.sh` antes de
`flutter build web`. El script descarga versiones fijas del motor y modelos,
verifica SHA-256 y guarda sus licencias en `web/ocr/` (no se suben al
repositorio). En Pages esos archivos se sirven desde el mismo sitio; cada modelo
se descarga cuando se utiliza su idioma. Se incluyen los 14 idiomas del selector
de proyectos; para idiomas personalizados no incluidos, el OCR muestra un error.
El modelo chino incluido es simplificado y la calidad del reconocimiento de
texto vertical puede variar.

Para activar la publicación, selecciona **GitHub Actions** en Settings → Pages.
En el entorno `github-pages`, permite la rama `main` y las etiquetas `v*` para
que los despliegues iniciados por una versión no queden bloqueados.
Al crear una etiqueta de versión `v*` que coincida con `pubspec.yaml`, el flujo
ejecuta pruebas focalizadas de almacenamiento y funciones visuales y despliega la
web sin reemplazar la política de privacidad. La suite completa aún contiene
fallos preexistentes y debe revisarse por separado.
No despliega etiquetas cuya versión ya no coincida con `main`.
Para publicar o repetir manualmente la versión actual sin crear otra release,
ejecuta **Desktop release** desde Actions con una etiqueta existente de esa
versión y activa `pages_only`. Esto publica el contenido actual de `main`.

## Funcionalidades

- **Biblioteca y editor:** proyectos y documentos locales, segmentos bilingües,
  borradores, historial, revisión, filtros, búsqueda y atajos de teclado.
- **Recursos de traducción:** glosarios y memorias compartidas, sugerencias,
  propuestas, notas contextuales y colecciones narrativas.
- **Intercambio de archivos:** importación y exportación de formatos de texto y
  formatos CAT, con soporte protegido para un subconjunto de XLIFF 1.2 y 2.0.
  La compatibilidad con extensiones de herramientas CAT aún no está certificada.
- **Documentos paralelos:** alineación por orden de archivos TXT, DOCX y PDF
  para construir memorias de traducción. La alineación requiere revisión humana.
- **Contexto visual:** imágenes, ZIP/CBZ y PDF vinculados a segmentos, con
  regiones rectangulares, contornos libres y lazo magnético.
- **OCR y maquetado:** reconocimiento de texto en Windows, Android y web y
  superposición de traducciones en modos Cómic y Documento. El modo Documento
  utiliza regiones vinculadas o coordenadas del texto reconocido; conserva el
  original cuando una traducción no cabe o su ubicación no es segura.
- **Respaldo:** exportación y restauración de la biblioteca con verificación
  de integridad, incluidos los archivos visuales.
- **Interfaz:** español e inglés, diseños adaptados a pantallas compactas y
  revisión ortográfica dependiente del sistema y del idioma de destino.

## Tecnología y organización

Kotoba está desarrollado con Flutter y Dart como un monolito modular. Utiliza
Riverpod para dependencias y estado, GoRouter para navegación y Drift/SQLite
para persistencia local.

- [`lib/core`](lib/core): base de datos, proveedores y componentes compartidos.
- [`lib/features`](lib/features): biblioteca, editor, recursos, contexto visual
  y herramientas editoriales, organizados por funcionalidad.
- [`lib/l10n`](lib/l10n): textos localizados en español e inglés.
- [`test`](test): pruebas automatizadas de repositorios, lógica y widgets.
- [`QA_CHECKLIST.md`](QA_CHECKLIST.md): escenarios de verificación manual.

Los borradores se conservan por separado de las versiones confirmadas. La
persistencia de segmentos utiliza autoguardado, y las confirmaciones mantienen
el historial y actualizan las contribuciones de memoria de traducción.

## Alcance y limitaciones

- Al importar texto u OCR de un PDF nuevo se crean regiones vinculadas a sus
  segmentos. Para documentos anteriores que ya tienen segmentos, crea las
  regiones manualmente o vuelve a importar el PDF en un documento vacío. Los
  PDF antiguos sin texto seleccionable no pueden identificarse como PDF.
- Las memorias TMX pueden importarse en UTF-8 o UTF-16 (con o sin BOM).

- El OCR depende del sistema y de la legibilidad del contenido; no está
  disponible en Linux ni macOS.
- La exportación visual genera páginas rasterizadas: no conserva texto
  seleccionable, enlaces ni capas. La estimación del fondo puede cubrir dibujos
  o dejar restos de texto original.
- La restauración solo se admite sobre una biblioteca vacía. El cierre abrupto
  durante operaciones pendientes y la interoperabilidad con archivos CAT reales
  requieren más validación.
- Las compilaciones de Windows no están firmadas y las de macOS no están
  notarizadas. Linux y macOS requieren pruebas adicionales de funcionamiento.
- Sincronización, colaboración y traducción automática están fuera del alcance
  previsto para V1.0.
