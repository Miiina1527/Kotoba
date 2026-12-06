# Kotoba

Kotoba es un prototipo de traducción asistida que combina un editor bilingüe,
recursos lingüísticos y contexto visual. Está diseñado para trabajar localmente,
sin cuentas ni sincronización.

El proyecto está en desarrollo y todavía no es Kotoba V1.0. Sus plataformas
principales son Windows y Android; Linux y macOS cuentan con soporte inicial
pendiente de validación.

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
- **OCR y maquetado:** reconocimiento de texto en Windows y Android y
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
