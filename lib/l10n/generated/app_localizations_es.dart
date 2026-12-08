// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get languageMenu => 'Idioma de la interfaz';

  @override
  String get spanish => 'Español';

  @override
  String get englishPartial => 'English';

  @override
  String get editorAndContext => 'Editor + contexto';

  @override
  String languageSaveError(String error) {
    return 'No se pudo guardar el idioma: $error';
  }

  @override
  String get newProject => 'Nuevo proyecto';

  @override
  String get blankProject => 'Proyecto en blanco';

  @override
  String get fromVisual => 'Desde PDF o archivos visuales';

  @override
  String get fromMemory => 'Desde memoria de traducción';

  @override
  String get blankProjectHint => 'Empieza con un documento vacío.';

  @override
  String get fromVisualHint => 'Importa páginas y revisa el texto extraído.';

  @override
  String get fromMemoryHint =>
      'Crea segmentos a partir de una memoria existente.';

  @override
  String get firstProject => 'Crear mi primer proyecto';

  @override
  String get about => 'Acerca de';

  @override
  String get logoMenu => 'Logo de la aplicación';

  @override
  String get chooseLogo => 'Elegir logo';

  @override
  String get resetLogo => 'Restaurar logo predeterminado';

  @override
  String get backupMenu => 'Respaldos';

  @override
  String get createBackup => 'Crear respaldo';

  @override
  String get restoreBackup => 'Restaurar biblioteca vacía';

  @override
  String get workspaceTitle => 'Tu espacio de traducción';

  @override
  String get portfolio => 'Mi portafolio';

  @override
  String get configurePortfolio => 'Configurar enlace del portafolio';

  @override
  String get portfolioUrl => 'Dirección HTTPS de tu página';

  @override
  String get portfolioInvalidUrl =>
      'Introduce una URL válida que empiece por https://.';

  @override
  String portfolioError(String error) {
    return 'No se pudo abrir o guardar el portafolio: $error';
  }

  @override
  String get offlineDescription =>
      'Todo se guarda en este dispositivo, sin cuenta ni conexión.';

  @override
  String get searchProjects => 'Buscar proyectos';

  @override
  String libraryError(String error) {
    return 'No se pudo leer la biblioteca: $error';
  }

  @override
  String get noProjects => 'Todavía no hay proyectos.';

  @override
  String get noResults => 'No hay resultados.';

  @override
  String get emptyLibraryHint =>
      'Crea un proyecto en blanco, desde archivos visuales o desde una memoria de traducción.';

  @override
  String get rename => 'Renombrar';

  @override
  String get delete => 'Eliminar';

  @override
  String updatedAt(String date) {
    return 'Actualizado: $date';
  }

  @override
  String get projectCreateTitle => 'Nuevo proyecto';

  @override
  String get projectName => 'Nombre *';

  @override
  String get sourceLanguage => 'Idioma de origen';

  @override
  String get targetLanguage => 'Idioma de destino';

  @override
  String get optionalDescription => 'Descripción (opcional)';

  @override
  String get cancel => 'Cancelar';

  @override
  String get creating => 'Creando...';

  @override
  String get create => 'Crear';

  @override
  String get searchLanguage => 'Buscar idioma';

  @override
  String get addCustomLanguage => 'Añadir idioma personalizado';

  @override
  String useLanguage(String language) {
    return 'Usar «$language»';
  }

  @override
  String get languageNameOrCode => 'Nombre o código del idioma';

  @override
  String get add => 'Añadir';

  @override
  String get documentCreateTitle => 'Nuevo documento';

  @override
  String get documentTitle => 'Título';

  @override
  String workspaceOpenError(String error) {
    return 'Error al abrir el proyecto: $error';
  }

  @override
  String get projectNotFound => 'Proyecto no encontrado';

  @override
  String get backToLibrary => 'Volver a la biblioteca';

  @override
  String get projectTools => 'Herramientas del proyecto';

  @override
  String get addDocument => 'Agregar documento';

  @override
  String get createDocument => 'Crear documento';

  @override
  String workspaceDocumentsError(String error) {
    return 'Error al cargar documentos: $error';
  }

  @override
  String get document => 'Documento';

  @override
  String get newDocument => 'Nuevo documento';

  @override
  String get documents => 'Documentos';

  @override
  String get page => 'Página';

  @override
  String get allPages => 'Todas las páginas';

  @override
  String pageNumber(String number) {
    return 'Página $number';
  }

  @override
  String get editor => 'Editor';

  @override
  String get visualContextUtilities => 'Contexto y utilidades';

  @override
  String get dockPanels => 'Paneles divididos';

  @override
  String get dockInTabs => 'Acoplar en pestañas';

  @override
  String get splitPanels => 'Dividir paneles';

  @override
  String get dockedPanel => 'Panel acoplado';

  @override
  String get proposals => 'Propuestas';

  @override
  String get notes => 'Notas';

  @override
  String get glossaryAndMemory => 'Glosario y memoria';

  @override
  String workspaceSegmentsError(String error) {
    return 'Error al leer segmentos: $error';
  }

  @override
  String get previousSegment => 'Segmento anterior (Alt+Arriba)';

  @override
  String get nextSegment => 'Segmento siguiente (Alt+Abajo)';

  @override
  String get searchInDocument => 'Buscar en el documento';

  @override
  String get status => 'Estado';

  @override
  String get import => 'Importar';

  @override
  String get pasteText => 'Pegar texto';

  @override
  String get exportScript => 'Exportar guion';

  @override
  String get importProtectedXliff => 'Importar XLIFF protegido';

  @override
  String get exportProtectedXliff => 'Exportar XLIFF protegido';

  @override
  String get undo => 'Deshacer';

  @override
  String get importFile => 'Importar un archivo';

  @override
  String get noSegmentsForFilters => 'No hay segmentos para estos filtros.';

  @override
  String get clearFilters => 'Limpiar filtros';

  @override
  String get emptyDocumentHint =>
      'Un segmento es una parte del texto que puedes traducir y revisar por separado.';

  @override
  String get saveDraftsDone => 'Borradores guardados.';

  @override
  String saveDraftsError(String error) {
    return 'No se pudieron guardar los cambios: $error';
  }

  @override
  String operationReverted(String operation) {
    return 'Operación «$operation» revertida.';
  }

  @override
  String get segmentRestored => 'Segmento restaurado.';

  @override
  String get segmentIgnored => 'Segmento ignorado.';

  @override
  String get restore => 'Restaurar';

  @override
  String get segmentDeleted => 'Segmento eliminado definitivamente.';

  @override
  String deleteSegmentError(String error) {
    return 'No se pudo eliminar: $error';
  }

  @override
  String get segmentsMergedUndo => 'Segmentos fusionados. Puedes deshacerlo.';

  @override
  String get importCompletedUndo =>
      'Importación lista. Usa Deshacer si hace falta.';

  @override
  String get protectedXliffSummary =>
      'Se necesita un documento vacío y los mismos idiomas del proyecto. Algunos textos pueden quedar ocultos o no editables. La compatibilidad con memoQ y Wordfast no está certificada. Conserva una copia del archivo original.';

  @override
  String get showDetails => 'Ver detalles';

  @override
  String get protectedXliffWarning =>
      'Solo se admiten XLIFF 2.0 con códigos ph, pc, mrk y pares sc/ec dentro de un segmento, o XLIFF 1.2 sin segmentación con g, x, ph, mrk, it y pares bpt/ept y bx/ex con rid. El subflujo sub se conserva sin editar dentro de ph, bpt, ept o it: puede contener texto traducible que no aparecerá en el editor. Al confirmar o exportar cambios se comprueba que el contenido de mrk protegido o no traducible coincida con el original; se permite conservar sin cambios un destino anterior distinto. No se admiten restricciones de reordenamiento. Se requiere un documento vacío y los idiomas exactos del proyecto. Otros códigos se rechazan. Las variantes de memoQ y Wordfast no están certificadas. El original se conserva para exportarlo; guarda también una copia.';

  @override
  String get chooseFile => 'Elegir archivo';

  @override
  String get chooseXliff => 'Elegir XLIFF 1.2 o 2.0';

  @override
  String get xliffTooLarge => 'El XLIFF supera 8 MB.';

  @override
  String protectedXliffImported(int count) {
    return 'Se importaron $count segmentos XLIFF protegidos.';
  }

  @override
  String protectedXliffImportError(String error) {
    return 'No se pudo importar el XLIFF: $error';
  }

  @override
  String protectedXliffExportError(String error) {
    return 'No se pudo exportar el XLIFF: $error';
  }

  @override
  String scriptExportError(String error) {
    return 'No se pudo exportar el guion: $error';
  }

  @override
  String get corrector => 'Corrector';

  @override
  String spellCheckError(String error) {
    return 'Error del corrector: $error';
  }

  @override
  String get selectSegmentForProposals =>
      'Selecciona un segmento para ver sus propuestas.';

  @override
  String get selectSegmentForNotes =>
      'Selecciona un segmento para ver sus notas.';

  @override
  String segmentNotes(int number) {
    return 'Notas · segmento #$number';
  }

  @override
  String get bilingualEditor => 'Editor bilingüe';

  @override
  String confirmedSegmentCount(int translated, int total) {
    return '$translated / $total segmentos confirmados';
  }

  @override
  String get saveAllDrafts => 'Guardar todos los borradores (Ctrl+S)';

  @override
  String get showAllSegments => 'Mostrar todos los segmentos';

  @override
  String get focusMode => 'Modo de enfoque';

  @override
  String get switchToCards => 'Cambiar a tarjetas';

  @override
  String get switchToCompact => 'Cambiar a vista compacta';

  @override
  String get allStatuses => 'Todos los estados';

  @override
  String get ignored => 'Ignorados';

  @override
  String get emptyDocument => 'Este documento todavía no tiene segmentos.';

  @override
  String get statusPending => 'Pendiente';

  @override
  String get statusInProgress => 'En progreso';

  @override
  String get statusTranslated => 'Traducido';

  @override
  String get statusReviewed => 'Revisado';

  @override
  String operationError(String error) {
    return 'Error en la operación: $error';
  }

  @override
  String get detectedTextReview => 'Revisar texto detectado';

  @override
  String detectedSegmentsSummary(int count) {
    return '$count segmentos detectados. Corrige el texto, une líneas de la misma página o elimina las que no quieras importar.';
  }

  @override
  String get groupSimilarLines => 'Agrupar líneas similares';

  @override
  String get undoGrouping => 'Deshacer agrupación';

  @override
  String failedOcrPages(int count) {
    return 'No se pudo leer $count página(s)';
  }

  @override
  String get emptyOcrReview => 'No hay texto OCR para importar.';

  @override
  String get mergeWithPreviousSegment => 'Unir con el segmento anterior';

  @override
  String get removeDetectedSegment => 'Quitar segmento detectado';

  @override
  String get sourceText => 'Texto de origen';

  @override
  String get createSegments => 'Crear segmentos';

  @override
  String mergedLinesNotice(int count) {
    return 'Se agruparon $count líneas. Revisa el resultado.';
  }

  @override
  String get visualContext => 'Contexto visual';

  @override
  String get noVisualPages => 'Aún no hay páginas visuales.';

  @override
  String get addFiles => 'Agregar archivos';

  @override
  String get visualOptions => 'Opciones visuales';

  @override
  String get extractText => 'Extraer texto';

  @override
  String get exportVisualPdf => 'Exportar PDF visual';

  @override
  String get deletePage => 'Eliminar página';

  @override
  String get showLinkedTranslations => 'Superponer traducciones';

  @override
  String get hideLinkedTranslations => 'Ocultar traducciones';

  @override
  String get showOverlaySwitch => 'Superponer traducciones vinculadas';

  @override
  String get visualLayoutMode => 'Modo de maquetación';

  @override
  String get visualLayoutComic => 'Cómic / manga';

  @override
  String get visualLayoutDocument => 'Documento';

  @override
  String get visualDocumentHint =>
      'Usa regiones rectangulares vinculadas o las coordenadas del texto extraído. Revisa cada página: las áreas sin ubicación, superpuestas o demasiado pequeñas conservan el original.';

  @override
  String visualDocumentStatus(int placed, int overflow, int unplaced) {
    return 'Documento: $placed áreas listas; $overflow no caben; $unplaced segmentos sin área utilizable.';
  }

  @override
  String get visualDocumentMissing =>
      'La página no está asociada a un documento.';

  @override
  String get visualDocumentPdfWarning =>
      'Se exportarán imágenes con las traducciones colocadas en regiones rectangulares vinculadas o coordenadas del texto extraído. Las áreas que no sean utilizables conservarán el original. El PDF no conservará texto seleccionable, enlaces ni la estructura original. El fondo puede tapar dibujos o dejar visible texto original; revisa cada página y no lo uses para ocultar información confidencial.';

  @override
  String get drawRegion => 'Dibujar región';

  @override
  String get dragOnImage => 'Arrastra sobre la imagen';

  @override
  String get freeform => 'Forma libre';

  @override
  String get magneticLassoPreparing => 'Preparando lazo…';

  @override
  String get magneticLasso => 'Lazo magnético';

  @override
  String get magneticLassoHint => 'Traza cerca del borde; revisa el resultado.';

  @override
  String get zoomOut => 'Reducir zoom';

  @override
  String get zoomIn => 'Ampliar zoom';

  @override
  String get fitViewer => 'Ajustar al visor';

  @override
  String regionsCount(int count) {
    return '$count regiones';
  }

  @override
  String get emptyRegionHint =>
      'Activa “Dibujar región” y arrastra sobre la página.';

  @override
  String numberedRegion(int number) {
    return 'Región $number';
  }

  @override
  String get deleteRegion => 'Eliminar región';

  @override
  String get linkSegments => 'Vincular segmentos';

  @override
  String get editContour => 'Editar contorno';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get navigate => 'Navegar';

  @override
  String get polygonEditHint =>
      'Toca o arrastra un punto. Para acercar y desplazar la imagen, activa Navegar; desactívalo para editar.';

  @override
  String get addPoint => 'Añadir punto';

  @override
  String get removePoint => 'Eliminar punto';

  @override
  String noPointSelected(int count) {
    return '$count puntos · ninguno seleccionado';
  }

  @override
  String selectedPoint(int selected, int count) {
    return 'Punto $selected de $count';
  }

  @override
  String get saveContour => 'Guardar contorno';

  @override
  String openImageError(String error) {
    return 'No se pudo abrir la imagen: $error';
  }

  @override
  String saveContourError(String error) {
    return 'No se pudo guardar el contorno: $error';
  }

  @override
  String get insertTag => 'Insertar tag:';

  @override
  String get selectWholeTag => 'Selecciona el tag completo, no una parte.';

  @override
  String get deleteSegmentPermanently => 'Eliminar segmento definitivamente';

  @override
  String get deleteSegmentWarning =>
      'Se eliminarán el texto original, la traducción y los datos editoriales vinculados, y se limpiará el historial de deshacer del documento. Esta acción no se puede deshacer.';

  @override
  String suggestionsLoadError(String error) {
    return 'No se pudieron cargar las sugerencias: $error';
  }

  @override
  String get loadingSuggestions => 'Cargando sugerencias...';

  @override
  String get glossaryHeading => 'GLOSARIO';

  @override
  String get memoryHeading => 'MEMORIA DE TRADUCCIÓN';

  @override
  String get showMoreSuggestions => 'Ver todas las sugerencias';

  @override
  String get showFewerSuggestions => 'Mostrar menos sugerencias';

  @override
  String get insertSuggestionHint =>
      'Selecciona una sugerencia para insertarla en el cursor.';

  @override
  String confirmationHistoryTitle(int number) {
    return 'Confirmaciones de #$number';
  }

  @override
  String get noConfirmedVersions => 'Aún no hay versiones confirmadas.';

  @override
  String versionNumber(int number) {
    return 'Versión $number';
  }

  @override
  String get close => 'Cerrar';

  @override
  String splitSegmentTitle(int number) {
    return 'Dividir segmento #$number';
  }

  @override
  String get splitSegmentHint =>
      'Escribe una parte por línea. El segmento original y su historial se conservarán para poder deshacer esta operación.';

  @override
  String get sourceTextParts => 'Partes del texto original';

  @override
  String partsCount(int count) {
    return '$count partes';
  }

  @override
  String get previewAndSplit => 'Previsualizar y dividir';

  @override
  String get confirmSplit => 'Confirmar división';

  @override
  String get back => 'Volver';

  @override
  String get split => 'Dividir';

  @override
  String selectSegment(int number) {
    return 'Seleccionar segmento $number';
  }

  @override
  String get translation => 'Traducción';

  @override
  String get writeTranslation => 'Escribe una traducción...';

  @override
  String get confirmTranslation => 'Confirmar traducción';

  @override
  String get confirmationHistory => 'Historial de confirmaciones';

  @override
  String get ignoreSegment => 'Ignorar segmento';

  @override
  String get restoreSegment => 'Restaurar segmento';

  @override
  String get deletePermanently => 'Eliminar definitivamente';

  @override
  String saveError(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get splitSegment => 'Dividir segmento';

  @override
  String get originalHeading => 'ORIGINAL';

  @override
  String get moreSegmentActions => 'Más acciones del segmento';

  @override
  String get draftPending => 'Cambios pendientes';

  @override
  String get draftSaved => 'Guardado';

  @override
  String get confirmAndNext => 'Confirmar y siguiente';

  @override
  String get saving => 'Guardando...';

  @override
  String get review => 'Revisar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get alignmentTitle => 'Alinear documentos';

  @override
  String get alignmentInstructions =>
      'Cada línea TXT/PDF o párrafo DOCX no vacío forma una unidad. La correspondencia inicial es por orden, no automática: revisa y marca cada par. Puedes editar, insertar espacios, unir o descartar líneas. Para dividir una línea, introduce un salto y usa Dividir.';

  @override
  String reviewedPairsCount(int reviewed, int total) {
    return 'Pares revisados: $reviewed / $total';
  }

  @override
  String pairReviewed(int number) {
    return 'Par $number revisado';
  }

  @override
  String originalLanguage(String language) {
    return 'Original ($language)';
  }

  @override
  String translationLanguage(String language) {
    return 'Traducción ($language)';
  }

  @override
  String get importReviewedPairs => 'Importar pares revisados';

  @override
  String get discardLine => 'Descartar línea';

  @override
  String get discardLineWarning =>
      'Esta línea no se importará a la memoria. El archivo original no se modificará.';

  @override
  String get discard => 'Descartar';

  @override
  String incompletePair(int number) {
    return 'El par $number está incompleto. Alinea o descarta las líneas sobrantes antes de importar.';
  }

  @override
  String reviewPairFirst(int number) {
    return 'Revisa y marca el par $number antes de importar.';
  }

  @override
  String get noPairsToImport => 'No hay pares para importar.';

  @override
  String get tooManyPairs => 'Se pueden importar hasta 5000 pares a la vez.';

  @override
  String missingLine(String label) {
    return '$label: sin línea';
  }

  @override
  String insertBlankIn(String label) {
    return 'Insertar espacio en $label';
  }

  @override
  String mergeNextIn(String label) {
    return 'Unir con siguiente en $label';
  }

  @override
  String splitLineIn(String label) {
    return 'Dividir en salto de línea en $label';
  }

  @override
  String removeLineIn(String label) {
    return 'Quitar línea o espacio en $label';
  }

  @override
  String get splitNeedsText =>
      'Escribe texto a ambos lados del salto de línea.';

  @override
  String get glossaries => 'Glosarios';

  @override
  String get memories => 'Memorias';

  @override
  String get translationResources => 'Recursos de traduccion';

  @override
  String get done => 'Listo';

  @override
  String get newGlossary => 'Nuevo glosario';

  @override
  String get glossaryName => 'Nombre del glosario';

  @override
  String get resourceLibrariesHint =>
      'Bibliotecas reutilizables para este par de idiomas.';

  @override
  String get emptyGlossaries => 'Crea tu primer glosario compartido.';

  @override
  String get differentLanguages => 'Idiomas distintos';

  @override
  String get projectPriority => 'Prioridad en este proyecto';

  @override
  String get noTerms => 'Aun no hay terminos.';

  @override
  String get deleteTerm => 'Eliminar termino';

  @override
  String shownTerms(int count) {
    return 'Se muestran 80 de $count terminos.';
  }

  @override
  String get addTerm => 'Agregar termino';

  @override
  String get exportTsv => 'Exportar TSV';

  @override
  String get deleteLibrary => 'Eliminar biblioteca';

  @override
  String get newTranslationMemory => 'Nueva memoria de traduccion';

  @override
  String get name => 'Nombre';

  @override
  String get newMemory => 'Nueva memoria';

  @override
  String get memoryHint =>
      'Las confirmaciones alimentan las memorias activas de este proyecto.';

  @override
  String get emptyMemories => 'Crea una memoria para reutilizar traducciones.';

  @override
  String savedPairs(int count) {
    return '$count pares guardados';
  }

  @override
  String get memoryDeduplicationHint =>
      'Se conservan variantes distintas; los pares exactos se deduplican.';

  @override
  String get alignParallelDocuments => 'Alinear documentos TXT/DOCX/PDF';

  @override
  String get preferredEquivalent => 'Equivalente preferido';

  @override
  String get alternativesSeparated => 'Alternativas (separadas con |)';

  @override
  String get optionalNote => 'Nota opcional';

  @override
  String get exportGlossary => 'Exportar glosario';

  @override
  String get tsvWithAlternatives => 'TSV (con alternativas)';

  @override
  String get tbxWithoutAlternatives =>
      'TBX-Basic (omite términos alternativos)';

  @override
  String get exportMemory => 'Exportar memoria';

  @override
  String importTermsQuestion(int count, String file) {
    return 'Importar $count terminos desde $file?';
  }

  @override
  String importPairsQuestion(int count, String file) {
    return 'Importar $count pares desde $file?';
  }

  @override
  String termsAdded(int count) {
    return 'Se agregaron $count terminos nuevos.';
  }

  @override
  String pairsAdded(int count) {
    return 'Se agregaron $count pares nuevos.';
  }

  @override
  String pairsAddedDeduplicated(int count) {
    return 'Se agregaron $count pares nuevos; los duplicados se omitieron.';
  }

  @override
  String glossaryImportError(String error) {
    return 'No se pudo importar el glosario: $error';
  }

  @override
  String glossaryExportError(String error) {
    return 'No se pudo exportar el glosario: $error';
  }

  @override
  String memoryImportError(String error) {
    return 'No se pudo importar la memoria: $error';
  }

  @override
  String memoryExportError(String error) {
    return 'No se pudo exportar la memoria: $error';
  }

  @override
  String parallelImportError(String error) {
    return 'No se pudieron importar los documentos paralelos: $error';
  }

  @override
  String get glossaryFileTypeError =>
      'Para glosarios selecciona TBX o un archivo CSV/TSV.';

  @override
  String get glossaryColumnsError =>
      'El archivo debe tener texto original y equivalente en dos columnas.';

  @override
  String get noTermsToImport => 'No hay terminos para importar.';

  @override
  String get memoryFileTypeError =>
      'TBX contiene términos; para la memoria usa TMX, XLIFF, CSV o TSV.';

  @override
  String get memoryColumnsError =>
      'El archivo debe tener una columna de texto original y otra de traduccion.';

  @override
  String get parallelFileSizeError =>
      'El archivo supera el límite de tamaño (TXT: 2 MB; DOCX/PDF: 16 MB).';

  @override
  String get extractingPdfText => 'Extrayendo texto PDF';

  @override
  String selectSourceDocument(String language) {
    return 'Selecciona el documento original ($language)';
  }

  @override
  String selectTranslatedDocument(String language) {
    return 'Selecciona el documento traducido ($language)';
  }

  @override
  String get extractionLimitations => 'Limitaciones de extracción';

  @override
  String get reviewAlignment => 'Revisar alineación';

  @override
  String get confirmImport => 'Confirmar importacion';

  @override
  String get exactDuplicatesSkipped =>
      'Los pares exactos duplicados se omitiran.';

  @override
  String duplicatesInFile(int count) {
    return 'Duplicados en el archivo: $count.';
  }

  @override
  String conflictsInFile(int count) {
    return 'Conflictos (mismo origen con destinos distintos): $count; se conservarán ambos destinos.';
  }

  @override
  String get addSourceSegments => 'Agregar segmentos originales';

  @override
  String get pasteSegmentsHint =>
      'Pega texto: cada linea no vacia se convertira en un segmento.';

  @override
  String get exampleLines => 'Primera linea\nSegunda linea\nTercera linea';

  @override
  String get adding => 'Agregando...';

  @override
  String get markReviewed => 'Marcar como revisado';

  @override
  String get optionalReviewer => 'Revisor (opcional)';

  @override
  String get optionalReviewNote => 'Nota (opcional)';

  @override
  String visibleSegments(int count) {
    return '$count segmentos visibles';
  }

  @override
  String get format => 'Formato';

  @override
  String get currentTranslation => 'Traduccion actual';

  @override
  String get segmentStatus => 'Estado del segmento';

  @override
  String get xliffTextOnlyExportWarning =>
      'Se exportan fuente y traducción; notas, estados y metadatos de Kotoba no se incluyen.';

  @override
  String get saveFile => 'Guardar archivo';

  @override
  String get customCsv => 'CSV personalizado';

  @override
  String get customTsv => 'TSV personalizado';

  @override
  String get importedStructure => 'Estructura del archivo importado';

  @override
  String get photoshopTsv => 'Photoshop · TSV para script';

  @override
  String get importTranslationData => 'Importar datos de traducción';

  @override
  String get importFileTooLarge => 'El archivo no puede superar 32 MB.';

  @override
  String get invalidUtf8Preview =>
      'Algunos caracteres no son UTF-8 válido. Revisa la vista previa antes de importar.';

  @override
  String columnNumber(int number) {
    return 'Columna $number';
  }

  @override
  String get coordinatesNeedFour =>
      'Las coordenadas OCR requieren las cuatro columnas x, y, w y h.';

  @override
  String invalidCoordinate(String value) {
    return 'Coordenada OCR no numérica: $value';
  }

  @override
  String get sourceColumnRequired =>
      'No se asignó una columna como Texto de origen. Desplázate horizontalmente por la tabla y asigna esa función a la columna que contiene el texto original (por ejemplo, “Japonés”). Las columnas Tomo, Capítulo, Página y Globo solo contienen metadatos.';

  @override
  String get importCancelled =>
      'La importación se canceló y no se guardaron cambios.';

  @override
  String get importSegmentsMetadata => 'Importar segmentos y metadatos';

  @override
  String get columnMappingHint =>
      'Asigna una función a cada columna. Las páginas vacías heredan la última página no vacía.';

  @override
  String get chooseSegmentFile =>
      'Elegir archivo TXT, CSV, TSV, XLSX, XLS o XLIFF';

  @override
  String get spreadsheet => 'Hoja de cálculo';

  @override
  String get firstRowHeaders => 'La primera fila contiene encabezados';

  @override
  String previewRows(int preview, int total) {
    return 'Vista previa: $preview filas de $total. Las vacías o sin texto de origen se omiten.';
  }

  @override
  String rowsRead(int count) {
    return '$count filas leídas (las vacías o sin texto de origen se omiten)';
  }

  @override
  String processingRow(int current, int total) {
    return 'Procesando fila $current de $total';
  }

  @override
  String get cancelImport => 'Cancelar importación';

  @override
  String get importing => 'Importando...';

  @override
  String get ignore => 'Ignorar';

  @override
  String get sourceColumn => 'Texto de origen';

  @override
  String get volume => 'Tomo';

  @override
  String get chapter => 'Capítulo';

  @override
  String get bubble => 'Globo';

  @override
  String get proposal => 'Propuesta';

  @override
  String get note => 'Nota';

  @override
  String get character => 'Personaje';

  @override
  String get coordinateX => 'Coordenada X';

  @override
  String get coordinateY => 'Coordenada Y';

  @override
  String get ocrWidth => 'Ancho OCR';

  @override
  String get ocrHeight => 'Alto OCR';

  @override
  String proposalsForSegment(int number) {
    return 'Propuestas · segmento #$number';
  }

  @override
  String get translationProposal => 'Propuesta de traduccion';

  @override
  String get optionalAuthor => 'Autor (opcional)';

  @override
  String get propose => 'Proponer';

  @override
  String get noProposals => 'Todavia no hay propuestas para este segmento.';

  @override
  String get proposalUsed => 'Usada';

  @override
  String get proposalDismissed => 'Descartada';

  @override
  String get useProposal => 'Usar';

  @override
  String get proposalAccepted =>
      'La propuesta ya es el borrador actual; la revision anterior se conserva.';

  @override
  String get newNote => 'Nueva nota';

  @override
  String get editNote => 'Editar nota';

  @override
  String get contextualNote => 'Nota contextual';

  @override
  String get save => 'Guardar';

  @override
  String get noContextNotes => 'Aun no hay notas en este contexto.';

  @override
  String noteUpdated(String date) {
    return 'Actualizada $date';
  }

  @override
  String get deleteNote => 'Eliminar nota';

  @override
  String modulesLoadError(String error) {
    return 'No se pudieron leer los modulos: $error';
  }

  @override
  String get modulePauseHint =>
      'Pausa herramientas sin borrar sus datos. Puedes reactivarlas cuando quieras.';

  @override
  String get moduleEnabled => 'Disponible en este proyecto';

  @override
  String get modulePaused => 'Pausado; los datos permanecen guardados';

  @override
  String get translationMemories => 'Memorias de traduccion';

  @override
  String get collectionsAndCharacters => 'Colecciones y personajes';

  @override
  String get contextualNotes => 'Notas contextuales';

  @override
  String get editorialProposals => 'Propuestas editoriales';

  @override
  String get narrativeCollections => 'Colecciones narrativas';

  @override
  String get narrativeDescription =>
      'Personajes, alias y relaciones direccionales';

  @override
  String get newNarrativeCollection => 'Nueva coleccion narrativa';

  @override
  String get deleteCollection => 'Eliminar coleccion';

  @override
  String deleteCollectionWarning(String name) {
    return 'Se eliminaran $name, sus personajes y relaciones. Las notas de proyecto no se eliminaran.';
  }

  @override
  String get shareCanonHint =>
      'Comparte el mismo canon entre proyectos del mismo par de idiomas.';

  @override
  String get newCollection => 'Nueva coleccion';

  @override
  String get noCollections => 'No hay colecciones todavia.';

  @override
  String get addCharacter => 'Agregar personaje';

  @override
  String get aliasesCommaSeparated => 'Alias separados por coma';

  @override
  String get description => 'Descripcion';

  @override
  String get twoCharactersRequired =>
      'Agrega dos personajes antes de crear una relacion.';

  @override
  String get newDirectedRelation => 'Nueva relacion dirigida';

  @override
  String get from => 'Desde';

  @override
  String get to => 'Hacia';

  @override
  String get relationTypeHint => 'Tipo (por ejemplo, protege a)';

  @override
  String addAliasFor(String name) {
    return 'Agregar alias a $name';
  }

  @override
  String get alias => 'Alias';

  @override
  String charactersCount(int count) {
    return '$count personajes';
  }

  @override
  String get relation => 'Relacion';

  @override
  String get deleteCharacter => 'Eliminar personaje';

  @override
  String get deleteRelation => 'Eliminar relacion';

  @override
  String get deleteCollectionAndCharacters =>
      'Eliminar coleccion y sus personajes';

  @override
  String get pageRange => 'Rango de páginas';

  @override
  String documentPageCount(int count) {
    return 'El documento tiene $count páginas.';
  }

  @override
  String get invalidPage => 'Introduce una página válida.';

  @override
  String get invalidEndPage =>
      'Introduce una página igual o posterior a Desde.';

  @override
  String get continueAction => 'Continuar';

  @override
  String visualSyncError(String error) {
    return 'No se pudo sincronizar la region visual: $error';
  }

  @override
  String get addVisualContext => 'Agregar contexto visual';

  @override
  String fileReadError(String file) {
    return 'No se pudo leer $file.';
  }

  @override
  String fileAdded(String file) {
    return 'Se agrego $file.';
  }

  @override
  String fileImportError(String error) {
    return 'No se pudo importar el archivo: $error';
  }

  @override
  String textExtractionError(String error) {
    return 'No se pudo completar la extracción de texto: $error';
  }

  @override
  String get visualPdfWarning =>
      'Elige un rango de páginas para exportar como imágenes con traducciones vinculadas superpuestas. El resultado no conservará texto seleccionable, enlaces ni la estructura original del PDF; el tamaño físico de las páginas también puede variar. Las traducciones sin región no aparecerán. Revisa el resultado: el fondo automático puede tapar dibujos o dejar visible texto original. No uses esta función para ocultar información confidencial.';

  @override
  String get preparePdf => 'Preparar PDF';

  @override
  String get noPagesToExport => 'No hay páginas para exportar.';

  @override
  String get reviewExport => 'Revisa la exportación';

  @override
  String get visualPdfNoTranslations =>
      'No se encontró ninguna traducción vinculada. El PDF contendrá únicamente las páginas originales.';

  @override
  String visualPdfOverflow(int count) {
    return '$count región(es) contienen texto que no cabe. Se conservará el original en esas áreas; ajusta las regiones o guarda el PDF así.';
  }

  @override
  String get saveAnyway => 'Guardar de todos modos';

  @override
  String get visualPdfExported => 'PDF visual exportado.';

  @override
  String visualPdfExportError(String error) {
    return 'No se pudo exportar el PDF visual: $error';
  }

  @override
  String get visualFileTooLarge => 'El archivo no puede superar 128 MB.';

  @override
  String get deleteVisualPage => 'Eliminar pagina visual';

  @override
  String deleteVisualPageWarning(String file) {
    return 'Se eliminara $file y sus regiones. Los segmentos no se eliminaran.';
  }

  @override
  String deleteVisualPageError(String error) {
    return 'No se pudo eliminar la pagina: $error';
  }

  @override
  String get contourTooLong =>
      'El contorno es demasiado largo. Traza una región más pequeña.';

  @override
  String get contourNeedsPoints =>
      'Dibuja un contorno con al menos tres puntos.';

  @override
  String magneticLassoError(String error) {
    return 'No se pudo preparar el lazo magnético: $error';
  }

  @override
  String linkToRegion(int number) {
    return 'Vincular a region $number';
  }

  @override
  String get linkRegionsHint =>
      'Selecciona uno o varios segmentos. La region puede reutilizarse en distintos segmentos.';

  @override
  String linkedSegmentsCount(int count) {
    return '$count segmentos vinculados';
  }

  @override
  String get saveLinks => 'Guardar vinculos';

  @override
  String get noFreeformContour =>
      'La región no tiene un contorno de forma libre.';

  @override
  String get contourUpdated => 'Contorno actualizado.';

  @override
  String contourUpdateError(String error) {
    return 'No se pudo actualizar el contorno: $error';
  }

  @override
  String get addImageHint => 'Agrega una imagen o comic CBZ.';

  @override
  String get importImage => 'Importar imagen';

  @override
  String get viewPage => 'Ver página';

  @override
  String get balloonsAndSegments => 'Globos y segmentos';

  @override
  String get invalidImageSize => 'Tamano de imagen no valido.';

  @override
  String regionsLoadError(String error) {
    return 'No se pudieron cargar las regiones: $error';
  }

  @override
  String get ocrEmptyDocumentsOnly =>
      'El OCR solo se puede ejecutar en documentos sin segmentos.';

  @override
  String get ocrNoPages => 'No hay páginas visuales disponibles para el OCR.';

  @override
  String get pdfTextTitle => 'Texto del PDF';

  @override
  String get pdfTextChoiceHint =>
      'El PDF contiene texto seleccionable. Puedes usarlo y aplicar OCR a páginas sin texto, o usar OCR en todas las páginas. En páginas mixtas el texto incrustado puede no incluir texto de imágenes.';

  @override
  String get useOcr => 'Usar OCR';

  @override
  String get usePdfText => 'Usar texto del PDF';

  @override
  String get ocrUnavailablePlatforms =>
      'Los archivos se importaron, pero el OCR solo está disponible en Windows, Android y web.';

  @override
  String get extractingPageText => 'Extrayendo texto de las páginas';

  @override
  String ocrUnavailableForPage(String file) {
    return '$file: el OCR no está disponible en esta plataforma.';
  }

  @override
  String get ocrCheckWindowsLanguage =>
      'Comprueba que el idioma OCR esté instalado en Windows.';

  @override
  String get ocrCheckSource =>
      'Comprueba el idioma de origen y que el texto sea legible.';

  @override
  String get ocrIncomplete => 'No se pudo completar el OCR';

  @override
  String get noTextDetected => 'No se detectó texto';

  @override
  String ocrPagesFailedDetails(int failed, int total, String details) {
    return 'No se detectó texto y ocurrió un error en $failed de $total página(s). Las páginas importadas se conservan. Consulta los detalles para diagnosticar el problema.\n\n$details';
  }

  @override
  String get savingSegments => 'Guardando segmentos';

  @override
  String get ocrDocumentHasSegments =>
      'El documento ya tiene segmentos; no se importó el OCR.';

  @override
  String segmentsCreatedForReview(int count) {
    return 'Se crearon $count segmentos para revisar.';
  }

  @override
  String get characters => 'Personajes';

  @override
  String get modulePausedHint =>
      'Este módulo está pausado. Actívalo desde Herramientas del proyecto.';

  @override
  String get paused => 'pausado';

  @override
  String get activateModuleHint =>
      'Activa este módulo desde Herramientas del proyecto.';

  @override
  String get newProposal => 'Nueva propuesta';

  @override
  String get saveProposal => 'Guardar propuesta';

  @override
  String proposalsLoadError(String error) {
    return 'No se pudieron cargar las propuestas: $error';
  }

  @override
  String get noInlineProposals => 'Todavía no hay propuestas.';

  @override
  String get applyProposal => 'Aplicar propuesta';

  @override
  String get discardProposal => 'Descartar propuesta';

  @override
  String get saveNote => 'Guardar nota';

  @override
  String get cancelEditing => 'Cancelar edición';

  @override
  String notesLoadError(String error) {
    return 'No se pudieron cargar las notas: $error';
  }

  @override
  String get noInlineNotes => 'Todavía no hay notas.';

  @override
  String charactersLoadError(String error) {
    return 'No se pudieron cargar los personajes: $error';
  }

  @override
  String linksLoadError(String error) {
    return 'No se pudieron cargar los vínculos: $error';
  }

  @override
  String get noCharactersHint =>
      'No hay personajes disponibles. Créelos desde Herramientas del proyecto.';

  @override
  String get memoryNotSelected =>
      'No se seleccionó una memoria; el proyecto quedó vacío.';

  @override
  String get importingMemory => 'Importando memoria de traducción';

  @override
  String createdButMemoryFailed(String error) {
    return 'El proyecto se creó, pero no se importó la memoria: $error';
  }

  @override
  String get selectProjectVisualFiles =>
      'Seleccionar archivos visuales del proyecto';

  @override
  String namedFileTooLarge(String file) {
    return '$file supera el limite de 128 MB.';
  }

  @override
  String createdButFilesFailed(String error) {
    return 'El proyecto se creo, pero no se completaron todos los archivos: $error';
  }

  @override
  String get saveKotobaBackup => 'Guardar respaldo de Kotoba';

  @override
  String get selectKotobaBackup => 'Seleccionar respaldo de Kotoba';

  @override
  String get selectedFileReadError =>
      'No se pudo leer el archivo seleccionado.';

  @override
  String get restoreLibrary => 'Restaurar biblioteca';

  @override
  String get restoreLibraryWarning =>
      'La restauracion solo funciona cuando la biblioteca esta vacia. No se sobrescribiran proyectos existentes.';

  @override
  String get validateAndRestore => 'Validar y restaurar';

  @override
  String get libraryRestored => 'Biblioteca restaurada correctamente.';

  @override
  String get renameProject => 'Renombrar proyecto';

  @override
  String get deleteProjectPermanently => 'Eliminar proyecto definitivamente';

  @override
  String deleteProjectWarning(String name) {
    return 'Se eliminara \"$name\" y todos sus documentos, segmentos e historial local. Exporta un respaldo desde la biblioteca antes de continuar. La accion no se puede deshacer.';
  }

  @override
  String get selectedFileAccessError =>
      'No se pudo acceder al archivo seleccionado.';

  @override
  String get logoUpdated => 'Logo actualizado.';

  @override
  String get logoRestored => 'Logo predeterminado restaurado.';

  @override
  String get importTranslationResource => 'Importar recurso de traduccion';

  @override
  String get exportResource => 'Exportar recurso';

  @override
  String get resourceFileTooLarge => 'El archivo no puede superar 16 MB.';

  @override
  String get memoryPickerTbxError =>
      'TBX contiene términos; usa TMX, XLIFF, CSV o TSV.';

  @override
  String get memoryPickerColumnsError =>
      'El archivo necesita columnas de origen y traducción.';

  @override
  String get noValidPairs => 'No hay pares válidos para importar.';

  @override
  String get allPairsNeedTexts =>
      'Todos los pares necesitan texto original y traducción.';

  @override
  String get parallelDocxWarning =>
      'DOCX: solo se extraen párrafos del cuerpo y tablas; se omiten formato, encabezados, pies, notas, cuadros de texto, imágenes y otros objetos. Revisa el texto y su orden antes de importar.';

  @override
  String get parallelPdfWarning =>
      'PDF: se importan líneas de texto seleccionable en el orden de extracción, que puede diferir del orden de lectura, especialmente en columnas y tablas. El texto en imágenes no se reconoce; revisa todas las páginas y pares.';

  @override
  String parallelPdfMissingText(String pages) {
    return 'Páginas sin texto seleccionable: $pages. Pueden contener imágenes con texto que se omitirá.';
  }

  @override
  String get tmxMetadataWarning =>
      'TMX: se importan texto fuente y traducción; propiedades, contextos y estados de otros CAT no se conservan.';

  @override
  String get tmxInlineWarning =>
      'TMX: se detectaron etiquetas inline. No se conservan ni se protegen; sus códigos internos pueden aparecer como texto. No uses esta importación si necesitas recuperar el formato o las etiquetas.';

  @override
  String get tbxMetadataWarning =>
      'TBX: solo se importan primer término por idioma y notas; identificadores, contextos y demás propiedades se descartan.';

  @override
  String get xliffMetadataWarning =>
      'XLIFF: se conservan fuente y traducción; notas, estados, segmentación avanzada y etiquetas inline no se importan. Los códigos internos de las etiquetas pueden aparecer como texto. No uses esta importación si necesitas recuperar el formato o las etiquetas.';

  @override
  String mergeCount(int count) {
    return 'Fusionar $count';
  }

  @override
  String get importUnevenColumns =>
      'Hay filas con distinto número de columnas; se completarán durante la vista previa.';

  @override
  String get importInvalidUtf8 =>
      'Se encontraron caracteres que no pudieron decodificarse como UTF-8.';

  @override
  String get importTextAfterQuote =>
      'Se encontró texto después de cerrar una celda entre comillas.';

  @override
  String get importUnclosedQuote =>
      'Hay una comilla sin cerrar; el resto del archivo se importará como parte de esa celda.';

  @override
  String importRowColumns(int row, int columns, int expected) {
    return 'La fila $row tiene $columns columnas; se completará hasta $expected.';
  }

  @override
  String importSourceLanguageMismatch(String file, String project) {
    return 'El idioma fuente XLIFF ($file) no coincide con el proyecto ($project).';
  }

  @override
  String importTargetLanguageMismatch(String file, String project) {
    return 'El idioma destino XLIFF ($file) no coincide con el proyecto ($project).';
  }

  @override
  String get visualPdfPixelLimit =>
      'El rango supera el límite de 20 millones de píxeles en total o 12 millones por página. Selecciona un rango más pequeño.';

  @override
  String get visualPdfMemoryLimit =>
      'Las páginas renderizadas superan el límite de 96 MB. Selecciona un rango más pequeño.';

  @override
  String get preparingVisualPdf => 'Preparando PDF visual';

  @override
  String get savingVisualPdf => 'Guardando PDF visual';

  @override
  String visualOpenError(String file) {
    return 'No se pudo abrir $file.';
  }

  @override
  String visualDimensionsChanged(String file) {
    return 'Las dimensiones de $file cambiaron.';
  }

  @override
  String get visualEncodeError => 'No se pudo codificar la página.';

  @override
  String visualAnalyzeError(String file) {
    return 'No se pudo analizar $file.';
  }

  @override
  String xliffProtectedTag(String value) {
    return 'El contenido protegido del tag $value no se puede modificar.';
  }

  @override
  String get xliffInvalidMarker => 'Marcador de tag inválido.';

  @override
  String get xliffIdentifierTooLong =>
      'El identificador del tag es demasiado largo.';

  @override
  String xliffUnknownTag(String value) {
    return 'Tag desconocido: $value.';
  }

  @override
  String xliffIncorrectClosing(String value) {
    return 'Cierre de tag incorrecto: $value.';
  }

  @override
  String xliffDuplicateTag(String value) {
    return 'Tag duplicado: $value.';
  }

  @override
  String xliffDuplicatePair(String value) {
    return 'Par de tags duplicado: $value.';
  }

  @override
  String xliffIncorrectPairClosing(String value) {
    return 'Cierre de par incorrecto: $value.';
  }

  @override
  String get xliffUnclosedTag => 'Falta cerrar un tag.';

  @override
  String get xliffMissingTags => 'Faltan tags del texto original.';

  @override
  String xliffSegmentError(int number, String message) {
    return 'Segmento $number: $message';
  }

  @override
  String get xliffEncoding => 'El XLIFF debe declarar codificación UTF-8.';

  @override
  String get xliffVersion =>
      'Solo se admiten XLIFF 1.2 y 2.0 con su namespace oficial.';

  @override
  String get xliffFileLanguages =>
      'Los archivos XLIFF deben tener los mismos idiomas.';

  @override
  String get xliffSegmentedSource =>
      'XLIFF 1.2 segmentado con seg-source aún no es compatible.';

  @override
  String get xliffInvalidSegment =>
      'Segmento XLIFF con source o target inválido.';

  @override
  String get xliffNoSegments => 'El XLIFF no contiene segmentos.';

  @override
  String get xliffNonTranslatable =>
      'El segmento está marcado como no traducible.';

  @override
  String get xliffReservedMarker =>
      'El texto contiene un marcador reservado de Kotoba.';

  @override
  String xliffUnsupportedInline(String value) {
    return 'Código inline XLIFF no compatible: $value.';
  }

  @override
  String get xliffCanReorder =>
      'La restricción canReorder aún no es compatible.';

  @override
  String get xliffMarkerNeedsMtype => 'El tag mrk necesita mtype.';

  @override
  String get xliffMissingInlineId => 'Código inline sin identificador.';

  @override
  String xliffMarkerNeedsType(String value) {
    return 'El tag mrk necesita $value.';
  }

  @override
  String get xliffIsolatedCodes =>
      'Los códigos aislados aún no son compatibles.';

  @override
  String get xliffAnonymousMarkers =>
      'No se admiten varios tags mrk sin identificador en un segmento.';

  @override
  String get xliffInlineMustBeEmpty => 'El código inline debe estar vacío.';

  @override
  String get xliffUnsupportedSubflow =>
      'Los subflujos inline aún no son compatibles.';

  @override
  String get xliffInvalidItPosition =>
      'El tag it necesita pos=\"begin\" o pos=\"end\".';

  @override
  String get xliffMissingPairReference =>
      'Los tags emparejados requieren una referencia explícita.';

  @override
  String xliffDuplicateInlineId(String value) {
    return 'Identificador inline duplicado: $value.';
  }

  @override
  String xliffUnmatchedTarget(String value) {
    return 'Código de destino sin equivalente en origen: $value.';
  }

  @override
  String xliffDuplicateTarget(String value) {
    return 'Código de destino duplicado: $value.';
  }

  @override
  String get xliffUnsupportedInlineNode => 'Nodo inline XLIFF no compatible.';

  @override
  String get xliffSizeLimit => 'El XLIFF supera 8 MB.';

  @override
  String get xliffSegmentLimit => 'El XLIFF supera 5000 segmentos.';

  @override
  String get xliffNoEditableSegments =>
      'No hay segmentos traducibles con texto.';

  @override
  String get xliffProjectLanguages =>
      'Los idiomas srcLang y trgLang del XLIFF deben coincidir con el proyecto.';

  @override
  String get xliffDocumentNotEmpty => 'Importa el XLIFF en un documento vacío.';

  @override
  String get xliffMissingLink =>
      'Falta el vínculo del segmento con el XLIFF original.';

  @override
  String get xliffInvalidLink => 'El vínculo del segmento XLIFF no es válido.';

  @override
  String get xliffChangedSegment =>
      'El segmento ya no coincide con su XLIFF original.';

  @override
  String get xliffMissingOriginal =>
      'Este documento no contiene un XLIFF original.';

  @override
  String get xliffSegmentMismatch =>
      'Los segmentos no corresponden al XLIFF original.';

  @override
  String get xliffMissingSegments =>
      'Faltan segmentos del XLIFF; no se puede exportar.';

  @override
  String get xliffSubflowWarningTitle => 'Texto dentro de tags XLIFF';

  @override
  String get xliffSubflowWarning =>
      'Este archivo contiene subflujos dentro de tags. Pueden incluir texto traducible que Kotoba no muestra ni permite editar. Se conservarán sin cambios al exportar. Si necesitas traducir ese texto, cancela y usa una herramienta compatible.';

  @override
  String backupMissingVisual(String value) {
    return 'Falta un archivo visual; no se puede respaldar sin perder datos: $value';
  }

  @override
  String backupCorruptVisual(String value) {
    return 'Un archivo visual no coincide con su huella; respaldo cancelado: $value';
  }

  @override
  String get backupSizeLimit => 'El respaldo supera el límite de 512 MB.';

  @override
  String get backupInvalidSize =>
      'El respaldo debe pesar como máximo 512 MB y no estar vacío.';

  @override
  String get backupInvalidPaths => 'El respaldo contiene rutas inválidas.';

  @override
  String get backupMissingManifest => 'El archivo no contiene un manifiesto.';

  @override
  String get backupIncompatible =>
      'El respaldo no es compatible con esta versión de Kotoba.';

  @override
  String get backupIncomplete => 'El respaldo está incompleto.';

  @override
  String get backupUnknownTable =>
      'El respaldo contiene una tabla desconocida.';

  @override
  String get backupForbiddenFile =>
      'El respaldo contiene un archivo no permitido.';

  @override
  String backupIntegrity(String value) {
    return 'No coincide la integridad de \"$value\".';
  }

  @override
  String get backupInvalidMediaTable =>
      'La tabla de archivos visuales es inválida.';

  @override
  String get backupInvalidMediaReference => 'Referencia multimedia inválida.';

  @override
  String get backupDuplicateMedia => 'Nombre multimedia duplicado.';

  @override
  String get backupMissingMedia => 'Faltan archivos visuales en el respaldo.';

  @override
  String backupInvalidMediaHash(String value) {
    return 'No coincide la huella del archivo $value.';
  }

  @override
  String get backupLibraryNotEmpty =>
      'La restauración solo se permite en una biblioteca vacía; exporta un respaldo y no se sobrescribirán datos.';

  @override
  String backupMissingTable(String value) {
    return 'Falta la tabla \"$value\" en el respaldo.';
  }

  @override
  String get backupInvalidMediaName => 'Nombre de archivo multimedia inválido.';

  @override
  String backupExistingFile(String value) {
    return 'El archivo ya existe; no se sobrescribió: $value';
  }

  @override
  String get backupLibraryChanged =>
      'La biblioteca dejó de estar vacía; no se modificaron sus datos.';

  @override
  String backupInvalidTable(String value) {
    return 'Datos inválidos en \"$value\".';
  }

  @override
  String backupInvalidRow(String value) {
    return 'Fila inválida en \"$value\".';
  }

  @override
  String segmentFileRows(String value) {
    return 'El archivo supera el máximo de $value filas.';
  }

  @override
  String segmentFileColumns(String value) {
    return 'El archivo supera el máximo de $value columnas.';
  }

  @override
  String segmentFileUnits(String value) {
    return 'El archivo supera el máximo de $value unidades.';
  }

  @override
  String segmentUnsupportedSpreadsheet(String value) {
    return 'Formato de hoja de cálculo no admitido: .$value';
  }

  @override
  String get segmentNoSheets => 'El libro no contiene hojas de cálculo.';

  @override
  String segmentMissingSheet(String value) {
    return 'No se encontró la hoja \"$value\".';
  }

  @override
  String segmentSheetRows(String value) {
    return 'La hoja supera el máximo de $value filas.';
  }

  @override
  String segmentSheetColumns(String value) {
    return 'La hoja supera el máximo de $value columnas.';
  }

  @override
  String get visualExtractingImages => 'Extrayendo imágenes';

  @override
  String get visualExtractingPages => 'Extrayendo páginas';

  @override
  String get visualValidatingPages => 'Validando páginas';

  @override
  String get visualSavingPages => 'Guardando páginas';

  @override
  String get visualExtractingPdf => 'Extrayendo PDF por páginas';

  @override
  String get importingTranslationMemory => 'Importando memoria de traducción';

  @override
  String get creatingSegmentsProgress => 'Creando segmentos';

  @override
  String get visualInputSize => 'El archivo debe pesar entre 1 byte y 128 MB.';

  @override
  String get visualUnsupportedFile =>
      'Usa imágenes PNG/JPG, ZIP/CBZ, PDF o DOCX.';

  @override
  String get visualImportNoPages =>
      'El archivo no contiene páginas o imágenes PNG/JPG compatibles.';

  @override
  String get visualPageCountLimit =>
      'El paquete supera el máximo de 1000 páginas.';

  @override
  String visualPageSizeLimit(String value) {
    return 'La página $value está vacía o supera el límite de 50 MB.';
  }

  @override
  String get visualTotalPagesLimit =>
      'Las páginas descomprimidas superan el límite de 512 MB.';

  @override
  String get visualDuplicatePages =>
      'Todas las páginas de este archivo ya están en el proyecto.';

  @override
  String get visualTexSizeLimit => 'El archivo TEX supera el límite de 128 MB.';

  @override
  String get visualTexNoReferences =>
      'El archivo TEX no contiene comandos includegraphics.';

  @override
  String get visualTexReferenceCount =>
      'El archivo TEX referencia más de 1000 imágenes.';

  @override
  String visualTexUnsafeReference(String value) {
    return 'Referencia de imagen TEX no segura: $value';
  }

  @override
  String visualTexMissingImage(String value) {
    return 'No se encontró la imagen TEX: $value';
  }

  @override
  String visualTexOutsideFolder(String value) {
    return 'La imagen TEX sale de su carpeta: $value';
  }

  @override
  String visualTexImageSize(String value) {
    return 'La imagen TEX $value está vacía o supera el límite de 50 MB.';
  }

  @override
  String get visualTexTotalSize =>
      'Las imágenes referenciadas superan el límite de 512 MB.';

  @override
  String get visualTexPackageSize =>
      'El paquete de imágenes TEX supera el límite de 128 MB.';

  @override
  String get visualRegionOutsidePage =>
      'La región debe estar dentro de la página.';

  @override
  String get visualRegionTooSmall =>
      'La región es demasiado pequeña o sale de la página.';

  @override
  String get visualInvalidContour => 'El contorno de la región no es válido.';

  @override
  String get visualContourArea => 'El contorno debe encerrar una superficie.';

  @override
  String get visualContourOutsidePage =>
      'El contorno debe estar dentro de la página.';

  @override
  String get visualNoContour =>
      'La región no tiene un contorno de forma libre.';

  @override
  String get visualInvalidRegionLink =>
      'Vincula la región solo con segmentos activos del mismo documento.';

  @override
  String get visualPdfNoPages => 'El PDF no contiene páginas.';

  @override
  String get visualPdfPageCount => 'El PDF supera el máximo de 1000 páginas.';

  @override
  String visualPdfInvalidDimensions(String value) {
    return 'Dimensiones inválidas en la página $value.';
  }

  @override
  String visualPdfRenderError(String value) {
    return 'No se pudo renderizar la página $value.';
  }

  @override
  String get visualArchiveFileCount =>
      'El paquete contiene demasiados archivos.';

  @override
  String visualArchiveUnsafePath(String value) {
    return 'El paquete contiene una ruta no segura: $value';
  }

  @override
  String visualArchivePageSize(String value) {
    return 'La página $value tiene un tamaño no válido.';
  }

  @override
  String get visualArchiveTotalSize =>
      'El contenido descomprimido supera el límite de 512 MB.';

  @override
  String visualArchiveExtract(String value) {
    return 'No se pudo extraer $value.';
  }

  @override
  String visualInvalidImage(String value) {
    return '$value no es una imagen PNG/JPG válida.';
  }

  @override
  String visualImagePixelLimit(String value) {
    return '$value supera el límite de píxeles.';
  }

  @override
  String visualImageDecode(String value) {
    return '$value no se pudo decodificar.';
  }

  @override
  String visualImageFormat(String value) {
    return '$value no usa el formato PNG o JPG admitido.';
  }

  @override
  String get parallelTextSize => 'Cada archivo debe pesar como máximo 2 MB.';

  @override
  String get parallelInvalidUtf8 => 'El archivo no parece ser texto UTF-8.';

  @override
  String get parallelNoLines => 'El archivo no contiene líneas.';

  @override
  String get parallelLineLimit =>
      'Cada archivo admite hasta 5000 líneas no vacías.';

  @override
  String get parallelUnsupportedFile => 'Selecciona un archivo TXT o DOCX.';

  @override
  String get parallelDocxSize => 'El archivo DOCX supera 16 MB.';

  @override
  String get parallelDocxFiles => 'El DOCX contiene demasiados archivos.';

  @override
  String get parallelDocxLinks => 'El DOCX contiene enlaces no admitidos.';

  @override
  String get parallelDocxXmlSize =>
      'El texto descomprimido del DOCX supera 8 MB o está vacío.';

  @override
  String get parallelDocxMainCount =>
      'El DOCX no contiene un documento principal único.';

  @override
  String get parallelDocxMainInvalid =>
      'El DOCX no contiene un documento principal válido.';

  @override
  String get parallelDocxRead =>
      'No se pudo leer el documento principal del DOCX.';

  @override
  String get parallelDocxDoctype =>
      'El DOCX contiene una declaración XML no admitida.';

  @override
  String get parallelDocxInvalid =>
      'El documento principal del DOCX no es válido.';

  @override
  String get parallelDocxBody => 'El DOCX no contiene un cuerpo válido.';

  @override
  String get parallelDocxTrackedChanges =>
      'El DOCX contiene cambios controlados; acéptalos o recházalos en Word antes de importarlo.';

  @override
  String get parallelDocxParagraphLimit =>
      'Cada archivo admite hasta 5000 párrafos no vacíos.';

  @override
  String get parallelDocxNoParagraphs =>
      'El DOCX no contiene párrafos de texto legible.';

  @override
  String get parallelPdfSize => 'El PDF supera 16 MB.';

  @override
  String get parallelPdfPages => 'El PDF supera 500 páginas.';

  @override
  String parallelPdfReadPage(int value) {
    return 'No se pudo leer la página $value del PDF.';
  }

  @override
  String get parallelPdfTextSize =>
      'El texto extraído del PDF supera el límite de 2 millones de caracteres.';

  @override
  String parallelPdfInvalidCharacters(int value) {
    return 'El texto de la página $value contiene caracteres inválidos; revísalo o usa OCR antes de importar.';
  }

  @override
  String get parallelPdfLineLimit => 'El PDF supera 5000 líneas de texto.';

  @override
  String get parallelPdfNoText =>
      'El PDF no contiene texto seleccionable. Usa OCR y revisa el resultado antes de importarlo.';

  @override
  String get visualLassoPixelLimit =>
      'El lazo admite imágenes de hasta 12 millones de píxeles.';

  @override
  String get visualLassoFileLimit => 'La imagen supera el límite de 50 MB.';

  @override
  String get visualLassoDecode => 'No se pudo analizar la imagen.';

  @override
  String get visualLassoDimensions =>
      'Las dimensiones de la imagen no coinciden con la página.';

  @override
  String get visualPdfTextGeometry =>
      'Las coordenadas del texto PDF son inválidas.';

  @override
  String get visualPdfTextInvalid => 'Texto PDF inválido.';

  @override
  String get visualPdfTextLine => 'Línea de texto PDF inválida.';

  @override
  String get visualPdfTextCoordinates => 'Coordenadas de texto PDF inválidas.';

  @override
  String get segmentTaggedAdd =>
      'No se pueden agregar segmentos a un XLIFF protegido.';

  @override
  String get segmentCollectionCreation =>
      'No se pudo crear la colección de personajes.';

  @override
  String segmentMissingVisualPage(int value) {
    return 'No se encontró una página visual para las coordenadas del segmento $value.';
  }

  @override
  String get segmentImportLimit =>
      'Importa un máximo de 25000 segmentos por operación.';

  @override
  String get segmentNoSourceRows =>
      'Agrega al menos una fila con texto original.';

  @override
  String get segmentOcrCoordinates =>
      'Las coordenadas OCR deben tener valores positivos.';

  @override
  String get segmentOcrOutsidePage =>
      'Las coordenadas OCR exceden los límites de la página visual.';

  @override
  String get segmentSplitParts => 'La división necesita al menos dos partes.';

  @override
  String get segmentMergeCount => 'Selecciona al menos dos segmentos.';

  @override
  String get segmentUnavailable =>
      'Uno de los segmentos ya no está disponible.';

  @override
  String get segmentDifferentDocuments =>
      'Selecciona segmentos del mismo documento.';

  @override
  String get segmentMissing => 'El segmento ya no existe.';

  @override
  String get segmentNothingToUndo =>
      'No hay una importación o edición que se pueda revertir.';

  @override
  String get segmentUndoChanged =>
      'No se puede revertir: uno de los segmentos ya tiene cambios. El historial se conserva para evitar perder trabajo.';

  @override
  String get segmentEmptyTranslation =>
      'No se puede confirmar una traducción vacía.';

  @override
  String get segmentTaggedOperation =>
      'Esta operación no está disponible en documentos XLIFF protegidos.';

  @override
  String get segmentConfirmFirst => 'Primero debes confirmar esta traducción.';

  @override
  String get segmentInvalidMetadata =>
      'Los metadatos de un segmento no son un objeto JSON.';

  @override
  String editorialUnknownModule(String value) {
    return 'Módulo desconocido: $value';
  }

  @override
  String get editorialEmptyNote => 'La nota no puede estar vacía.';

  @override
  String get editorialNoteContext => 'La nota ya no existe en este contexto.';

  @override
  String editorialUnknownNoteType(String value) {
    return 'Tipo de nota desconocido: $value';
  }

  @override
  String get editorialNoteTargetMissing =>
      'El elemento de esta nota ya no existe.';

  @override
  String get editorialSegmentMissing =>
      'El segmento ya no existe o está ignorado.';

  @override
  String get editorialCharacterNotLinked =>
      'Vincula solo personajes de colecciones del proyecto.';

  @override
  String get editorialEmptyProposal => 'Escribe una propuesta.';

  @override
  String get editorialEmptyCollection => 'Escribe un nombre de colección.';

  @override
  String get editorialCollectionLanguages =>
      'Los idiomas de la colección no coinciden con el proyecto.';

  @override
  String get editorialEmptyName => 'Escribe un nombre.';

  @override
  String get editorialEmptyAlias => 'Escribe el alias.';

  @override
  String get editorialSameCharacter =>
      'Una relación necesita dos personajes distintos.';

  @override
  String get editorialInvalidRelation =>
      'Selecciona dos personajes y un tipo de relación.';

  @override
  String get resourceMemoryLanguages =>
      'Los idiomas de la memoria no coinciden con el proyecto.';

  @override
  String get resourceMemoryLimit =>
      'Importa un máximo de 5000 equivalencias a la vez.';

  @override
  String get resourceNoPairs => 'No hay pares de origen y traducción válidos.';

  @override
  String get resourceMissingTerm =>
      'Completa el término original y su equivalente.';

  @override
  String get resourceNoTerms => 'No hay términos originales con equivalente.';

  @override
  String get resourceTermLimit =>
      'Importa un máximo de 5000 términos a la vez.';

  @override
  String get resourceGlossaryLanguages =>
      'Los idiomas del glosario no coinciden con el proyecto.';

  @override
  String resourceNoBilingualUnits(String format) {
    return 'El archivo $format no tiene unidades bilingües utilizables.';
  }

  @override
  String visualCleanupError(String original, String cleanup) {
    return 'No se pudo registrar el archivo ($original) y falló la limpieza local ($cleanup). Contacta soporte antes de volver a importar.';
  }

  @override
  String get visualStoredContour => 'Contorno visual inválido.';

  @override
  String get visualStoredContourPoint => 'Punto de contorno visual inválido.';

  @override
  String get projectNameRequired => 'Escribe un nombre para el proyecto.';

  @override
  String get projectLanguagesRequired =>
      'Escribe los idiomas de origen y destino.';

  @override
  String get projectLanguagesMustDiffer =>
      'Los idiomas de origen y destino deben diferir.';

  @override
  String get projectEmptyName => 'El nombre no puede estar vacío.';

  @override
  String get documentTitleRequired => 'Escribe un título.';

  @override
  String get projectMemoryPairs =>
      'Todos los pares necesitan texto original y traducción.';

  @override
  String get preparingImport => 'Preparando importación';

  @override
  String get preparingOperation => 'Preparando operación';

  @override
  String progressOf(int current, int total) {
    return '$current de $total';
  }

  @override
  String get defaultDocumentTitle => 'Documento 1';

  @override
  String get languageJapanese => 'Japonés';

  @override
  String get languageChinese => 'Chino';

  @override
  String get languageKorean => 'Coreano';

  @override
  String get spellMissingPlugin =>
      'El corrector de Windows no está disponible en esta compilación.';

  @override
  String get spellEmptyResponse => 'Respuesta vacía del corrector de Windows.';

  @override
  String get spellInvalidResponse =>
      'Respuesta inválida del corrector de Windows.';

  @override
  String get spellInvalidRange => 'El corrector devolvió un rango inválido.';

  @override
  String get spellInvalidRequest => 'Solicitud de corrector inválida.';

  @override
  String get spellMissingInput => 'Faltan idioma o texto.';

  @override
  String get spellInvalidInput => 'Idioma o texto de corrector inválido.';

  @override
  String get spellTextLimit =>
      'El texto no es válido o supera 16384 caracteres.';

  @override
  String get spellFactoryFailed =>
      'No se pudo iniciar el corrector de Windows.';

  @override
  String get spellDictionaryQuery =>
      'No se pudo consultar el diccionario de Windows.';

  @override
  String get spellDictionaryOpen =>
      'No se pudo abrir el diccionario de Windows.';

  @override
  String get spellUnsupported =>
      'No hay diccionario de Windows para el idioma de destino. Instálalo en la configuración de idioma de Windows.';

  @override
  String get spellCheckFailed => 'No se pudo revisar la ortografía en Windows.';

  @override
  String get spellReadErrors =>
      'No se pudieron leer los errores de ortografía.';

  @override
  String get spellTooManyErrors =>
      'El segmento tiene demasiados errores para revisarlo de una vez.';

  @override
  String get spellSuggestFailed => 'No se pudieron obtener sugerencias.';

  @override
  String get spellReadSuggestions => 'No se pudieron leer las sugerencias.';

  @override
  String get spellReadReplacement => 'No se pudo leer la corrección sugerida.';

  @override
  String get exportNoContent =>
      'Selecciona al menos la fuente o la traducción.';

  @override
  String get exportMissingLanguages =>
      'XLIFF requiere los idiomas del proyecto.';

  @override
  String get exportMissingTemplate =>
      'No hay una estructura de importación guardada.';

  @override
  String get exportTemplateInvalid =>
      'La plantilla de importación no es válida.';

  @override
  String get exportTemplateIncomplete =>
      'La plantilla de importación está incompleta.';

  @override
  String get logoUnsupportedFormat => 'El logo debe ser PNG, JPG o WebP.';

  @override
  String get logoMissingOrLarge => 'La imagen no existe o supera 20 MB.';

  @override
  String get logoInvalidPreference => 'La preferencia del logo no es válida.';

  @override
  String get localeNotInitialized => 'Las preferencias no están inicializadas.';

  @override
  String get localeWriteFailed => 'No se pudo escribir la preferencia.';

  @override
  String get visualOcrUnsupported =>
      'El reconocimiento OCR está disponible en Windows, Android y web.';

  @override
  String visualOcrLanguageUnsupported(String language) {
    return 'El OCR web no admite el idioma de origen: $language.';
  }

  @override
  String get operationImport => 'importación';

  @override
  String get operationSplit => 'división';

  @override
  String get operationMerge => 'fusión';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languagePortuguese => 'Portugués';

  @override
  String get languageFrench => 'Francés';

  @override
  String get languageGerman => 'Alemán';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languageRussian => 'Ruso';

  @override
  String get languageArabic => 'Árabe';

  @override
  String get languageThai => 'Tailandés';

  @override
  String get languageVietnamese => 'Vietnamita';

  @override
  String get languageHindi => 'Hindi';
}
