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

### Firma de Windows con SignPath

El flujo de escritorio está preparado para firmar `kotoba.exe` antes de
empaquetarlo en el ZIP, pero la firma está desactivada hasta configurar
SignPath. Mientras tanto los releases de Windows siguen sin firmar.

1. Solicita acceso en [SignPath Foundation](https://signpath.org/apply) y
   configura un proyecto con GitHub.com como sistema de compilación confiable.
   La aceptación depende de sus [condiciones](https://signpath.org/terms.html).
2. En SignPath, crea una configuración de artefacto para el ZIP generado por
   GitHub Actions que firme únicamente `kotoba.exe`, con las restricciones de
   metadatos de producto y versión requeridas por SignPath. Usa una muestra
   real para verificar el formato y acuerda la configuración con SignPath.
   No se deben firmar DLL de terceros con el certificado de la Foundation.
3. En **Settings > Secrets and variables > Actions** de este repositorio,
   añade el secreto `SIGNPATH_API_TOKEN` y las variables
   `SIGNPATH_ORGANIZATION_ID`, `SIGNPATH_PROJECT_SLUG`,
   `SIGNPATH_POLICY_SLUG` y `SIGNPATH_EXE_ARTIFACT_SLUG`, con los valores
   correspondientes de SignPath. No compartas el token ni lo subas al repositorio.
4. Solo cuando el proyecto esté aprobado y configurado, añade la variable
   `SIGNPATH_ENABLED` con el valor `true`. El flujo esperará la aprobación
   manual (hasta cinco horas) y comprobará la firma antes de crear el ZIP.
   Si falta configuración o falla la firma, no se crea el release de escritorio.

Antes de activar la integración, completa los demás requisitos que solicite
SignPath. La firma de macOS y su notarización requieren configuración de Apple
aparte; Linux, Android y la web no usan esta integración.

## Code signing policy

El acceso a la firma de código aún no está aprobado. Si se aprueba:
Free code signing provided by [SignPath.io](https://about.signpath.io),
certificate by [SignPath Foundation](https://signpath.org). Hasta entonces,
los releases de Windows no están firmados mediante SignPath.

- Autora y responsable de cambios: [Miiina1527](https://github.com/Miiina1527).
- Revisora de contribuciones: [Miiina1527](https://github.com/Miiina1527).
- Aprobadora de cada solicitud de firma: [Miiina1527](https://github.com/Miiina1527).

Consulta la [política de privacidad](https://miiina1527.github.io/Kotoba/),
incluidas las condiciones de los servicios de terceros.

## Compilación Android

Para generar el bundle de Play, configura la clave de subida local y ejecuta
`flutter build appbundle --release`. No uses `--no-pub`: Flutter necesita
regenerar el registro de plugins para release. Incrementa el número después de
`+` en `pubspec.yaml` antes de cada subida y prueba el arranque en un dispositivo
o emulador antes de publicarla. No compartas ni subas la clave o sus contraseñas.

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
En Android y iOS, la traducción se edita en pantalla completa en teléfonos
y en tabletas horizontales. El editor permite consultar sugerencias y, en
XLIFF, insertar etiquetas; al cerrarlo guarda el borrador.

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
  o dejar restos de texto original. Si una traducción no cabe en su región,
  se conserva el original y se avisa antes de guardar el PDF.
- La restauración solo se admite sobre una biblioteca vacía. El cierre abrupto
  durante operaciones pendientes y la interoperabilidad con archivos CAT reales
  requieren más validación.
- Las compilaciones de Windows no están firmadas y las de macOS no están
  notarizadas. Linux y macOS requieren pruebas adicionales de funcionamiento.
- Sincronización, colaboración y traducción automática están fuera del alcance
  previsto para V1.0.
