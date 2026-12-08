import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @languageMenu.
  ///
  /// In es, this message translates to:
  /// **'Idioma de la interfaz'**
  String get languageMenu;

  /// No description provided for @spanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// No description provided for @englishPartial.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get englishPartial;

  /// No description provided for @editorAndContext.
  ///
  /// In es, this message translates to:
  /// **'Editor + contexto'**
  String get editorAndContext;

  /// No description provided for @languageSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el idioma: {error}'**
  String languageSaveError(String error);

  /// No description provided for @newProject.
  ///
  /// In es, this message translates to:
  /// **'Nuevo proyecto'**
  String get newProject;

  /// No description provided for @blankProject.
  ///
  /// In es, this message translates to:
  /// **'Proyecto en blanco'**
  String get blankProject;

  /// No description provided for @fromVisual.
  ///
  /// In es, this message translates to:
  /// **'Desde PDF o archivos visuales'**
  String get fromVisual;

  /// No description provided for @fromMemory.
  ///
  /// In es, this message translates to:
  /// **'Desde memoria de traducción'**
  String get fromMemory;

  /// No description provided for @blankProjectHint.
  ///
  /// In es, this message translates to:
  /// **'Empieza con un documento vacío.'**
  String get blankProjectHint;

  /// No description provided for @fromVisualHint.
  ///
  /// In es, this message translates to:
  /// **'Importa páginas y revisa el texto extraído.'**
  String get fromVisualHint;

  /// No description provided for @fromMemoryHint.
  ///
  /// In es, this message translates to:
  /// **'Crea segmentos a partir de una memoria existente.'**
  String get fromMemoryHint;

  /// No description provided for @firstProject.
  ///
  /// In es, this message translates to:
  /// **'Crear mi primer proyecto'**
  String get firstProject;

  /// No description provided for @about.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get about;

  /// No description provided for @logoMenu.
  ///
  /// In es, this message translates to:
  /// **'Logo de la aplicación'**
  String get logoMenu;

  /// No description provided for @chooseLogo.
  ///
  /// In es, this message translates to:
  /// **'Elegir logo'**
  String get chooseLogo;

  /// No description provided for @resetLogo.
  ///
  /// In es, this message translates to:
  /// **'Restaurar logo predeterminado'**
  String get resetLogo;

  /// No description provided for @backupMenu.
  ///
  /// In es, this message translates to:
  /// **'Respaldos'**
  String get backupMenu;

  /// No description provided for @createBackup.
  ///
  /// In es, this message translates to:
  /// **'Crear respaldo'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In es, this message translates to:
  /// **'Restaurar biblioteca vacía'**
  String get restoreBackup;

  /// No description provided for @workspaceTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu espacio de traducción'**
  String get workspaceTitle;

  /// No description provided for @portfolio.
  ///
  /// In es, this message translates to:
  /// **'Mi portafolio'**
  String get portfolio;

  /// No description provided for @configurePortfolio.
  ///
  /// In es, this message translates to:
  /// **'Configurar enlace del portafolio'**
  String get configurePortfolio;

  /// No description provided for @portfolioUrl.
  ///
  /// In es, this message translates to:
  /// **'Dirección HTTPS de tu página'**
  String get portfolioUrl;

  /// No description provided for @portfolioInvalidUrl.
  ///
  /// In es, this message translates to:
  /// **'Introduce una URL válida que empiece por https://.'**
  String get portfolioInvalidUrl;

  /// No description provided for @portfolioError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir o guardar el portafolio: {error}'**
  String portfolioError(String error);

  /// No description provided for @offlineDescription.
  ///
  /// In es, this message translates to:
  /// **'Todo se guarda en este dispositivo, sin cuenta ni conexión.'**
  String get offlineDescription;

  /// No description provided for @searchProjects.
  ///
  /// In es, this message translates to:
  /// **'Buscar proyectos'**
  String get searchProjects;

  /// No description provided for @libraryError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer la biblioteca: {error}'**
  String libraryError(String error);

  /// No description provided for @noProjects.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay proyectos.'**
  String get noProjects;

  /// No description provided for @noResults.
  ///
  /// In es, this message translates to:
  /// **'No hay resultados.'**
  String get noResults;

  /// No description provided for @emptyLibraryHint.
  ///
  /// In es, this message translates to:
  /// **'Crea un proyecto en blanco, desde archivos visuales o desde una memoria de traducción.'**
  String get emptyLibraryHint;

  /// No description provided for @rename.
  ///
  /// In es, this message translates to:
  /// **'Renombrar'**
  String get rename;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @updatedAt.
  ///
  /// In es, this message translates to:
  /// **'Actualizado: {date}'**
  String updatedAt(String date);

  /// No description provided for @projectCreateTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo proyecto'**
  String get projectCreateTitle;

  /// No description provided for @projectName.
  ///
  /// In es, this message translates to:
  /// **'Nombre *'**
  String get projectName;

  /// No description provided for @sourceLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma de origen'**
  String get sourceLanguage;

  /// No description provided for @targetLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma de destino'**
  String get targetLanguage;

  /// No description provided for @optionalDescription.
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get optionalDescription;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @creating.
  ///
  /// In es, this message translates to:
  /// **'Creando...'**
  String get creating;

  /// No description provided for @create.
  ///
  /// In es, this message translates to:
  /// **'Crear'**
  String get create;

  /// No description provided for @searchLanguage.
  ///
  /// In es, this message translates to:
  /// **'Buscar idioma'**
  String get searchLanguage;

  /// No description provided for @addCustomLanguage.
  ///
  /// In es, this message translates to:
  /// **'Añadir idioma personalizado'**
  String get addCustomLanguage;

  /// No description provided for @useLanguage.
  ///
  /// In es, this message translates to:
  /// **'Usar «{language}»'**
  String useLanguage(String language);

  /// No description provided for @languageNameOrCode.
  ///
  /// In es, this message translates to:
  /// **'Nombre o código del idioma'**
  String get languageNameOrCode;

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// No description provided for @documentCreateTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo documento'**
  String get documentCreateTitle;

  /// No description provided for @documentTitle.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get documentTitle;

  /// No description provided for @workspaceOpenError.
  ///
  /// In es, this message translates to:
  /// **'Error al abrir el proyecto: {error}'**
  String workspaceOpenError(String error);

  /// No description provided for @projectNotFound.
  ///
  /// In es, this message translates to:
  /// **'Proyecto no encontrado'**
  String get projectNotFound;

  /// No description provided for @backToLibrary.
  ///
  /// In es, this message translates to:
  /// **'Volver a la biblioteca'**
  String get backToLibrary;

  /// No description provided for @projectTools.
  ///
  /// In es, this message translates to:
  /// **'Herramientas del proyecto'**
  String get projectTools;

  /// No description provided for @addDocument.
  ///
  /// In es, this message translates to:
  /// **'Agregar documento'**
  String get addDocument;

  /// No description provided for @createDocument.
  ///
  /// In es, this message translates to:
  /// **'Crear documento'**
  String get createDocument;

  /// No description provided for @workspaceDocumentsError.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar documentos: {error}'**
  String workspaceDocumentsError(String error);

  /// No description provided for @document.
  ///
  /// In es, this message translates to:
  /// **'Documento'**
  String get document;

  /// No description provided for @newDocument.
  ///
  /// In es, this message translates to:
  /// **'Nuevo documento'**
  String get newDocument;

  /// No description provided for @documents.
  ///
  /// In es, this message translates to:
  /// **'Documentos'**
  String get documents;

  /// No description provided for @page.
  ///
  /// In es, this message translates to:
  /// **'Página'**
  String get page;

  /// No description provided for @allPages.
  ///
  /// In es, this message translates to:
  /// **'Todas las páginas'**
  String get allPages;

  /// No description provided for @pageNumber.
  ///
  /// In es, this message translates to:
  /// **'Página {number}'**
  String pageNumber(String number);

  /// No description provided for @editor.
  ///
  /// In es, this message translates to:
  /// **'Editor'**
  String get editor;

  /// No description provided for @visualContextUtilities.
  ///
  /// In es, this message translates to:
  /// **'Contexto y utilidades'**
  String get visualContextUtilities;

  /// No description provided for @dockPanels.
  ///
  /// In es, this message translates to:
  /// **'Paneles divididos'**
  String get dockPanels;

  /// No description provided for @dockInTabs.
  ///
  /// In es, this message translates to:
  /// **'Acoplar en pestañas'**
  String get dockInTabs;

  /// No description provided for @splitPanels.
  ///
  /// In es, this message translates to:
  /// **'Dividir paneles'**
  String get splitPanels;

  /// No description provided for @dockedPanel.
  ///
  /// In es, this message translates to:
  /// **'Panel acoplado'**
  String get dockedPanel;

  /// No description provided for @proposals.
  ///
  /// In es, this message translates to:
  /// **'Propuestas'**
  String get proposals;

  /// No description provided for @notes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get notes;

  /// No description provided for @glossaryAndMemory.
  ///
  /// In es, this message translates to:
  /// **'Glosario y memoria'**
  String get glossaryAndMemory;

  /// No description provided for @workspaceSegmentsError.
  ///
  /// In es, this message translates to:
  /// **'Error al leer segmentos: {error}'**
  String workspaceSegmentsError(String error);

  /// No description provided for @previousSegment.
  ///
  /// In es, this message translates to:
  /// **'Segmento anterior (Alt+Arriba)'**
  String get previousSegment;

  /// No description provided for @nextSegment.
  ///
  /// In es, this message translates to:
  /// **'Segmento siguiente (Alt+Abajo)'**
  String get nextSegment;

  /// No description provided for @searchInDocument.
  ///
  /// In es, this message translates to:
  /// **'Buscar en el documento'**
  String get searchInDocument;

  /// No description provided for @status.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get status;

  /// No description provided for @import.
  ///
  /// In es, this message translates to:
  /// **'Importar'**
  String get import;

  /// No description provided for @pasteText.
  ///
  /// In es, this message translates to:
  /// **'Pegar texto'**
  String get pasteText;

  /// No description provided for @exportScript.
  ///
  /// In es, this message translates to:
  /// **'Exportar guion'**
  String get exportScript;

  /// No description provided for @importProtectedXliff.
  ///
  /// In es, this message translates to:
  /// **'Importar XLIFF protegido'**
  String get importProtectedXliff;

  /// No description provided for @exportProtectedXliff.
  ///
  /// In es, this message translates to:
  /// **'Exportar XLIFF protegido'**
  String get exportProtectedXliff;

  /// No description provided for @undo.
  ///
  /// In es, this message translates to:
  /// **'Deshacer'**
  String get undo;

  /// No description provided for @importFile.
  ///
  /// In es, this message translates to:
  /// **'Importar un archivo'**
  String get importFile;

  /// No description provided for @noSegmentsForFilters.
  ///
  /// In es, this message translates to:
  /// **'No hay segmentos para estos filtros.'**
  String get noSegmentsForFilters;

  /// No description provided for @clearFilters.
  ///
  /// In es, this message translates to:
  /// **'Limpiar filtros'**
  String get clearFilters;

  /// No description provided for @emptyDocumentHint.
  ///
  /// In es, this message translates to:
  /// **'Un segmento es una parte del texto que puedes traducir y revisar por separado.'**
  String get emptyDocumentHint;

  /// No description provided for @saveDraftsDone.
  ///
  /// In es, this message translates to:
  /// **'Borradores guardados.'**
  String get saveDraftsDone;

  /// No description provided for @saveDraftsError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron guardar los cambios: {error}'**
  String saveDraftsError(String error);

  /// No description provided for @operationReverted.
  ///
  /// In es, this message translates to:
  /// **'Operación «{operation}» revertida.'**
  String operationReverted(String operation);

  /// No description provided for @segmentRestored.
  ///
  /// In es, this message translates to:
  /// **'Segmento restaurado.'**
  String get segmentRestored;

  /// No description provided for @segmentIgnored.
  ///
  /// In es, this message translates to:
  /// **'Segmento ignorado.'**
  String get segmentIgnored;

  /// No description provided for @restore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get restore;

  /// No description provided for @segmentDeleted.
  ///
  /// In es, this message translates to:
  /// **'Segmento eliminado definitivamente.'**
  String get segmentDeleted;

  /// No description provided for @deleteSegmentError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar: {error}'**
  String deleteSegmentError(String error);

  /// No description provided for @segmentsMergedUndo.
  ///
  /// In es, this message translates to:
  /// **'Segmentos fusionados. Puedes deshacerlo.'**
  String get segmentsMergedUndo;

  /// No description provided for @importCompletedUndo.
  ///
  /// In es, this message translates to:
  /// **'Importación lista. Usa Deshacer si hace falta.'**
  String get importCompletedUndo;

  /// No description provided for @protectedXliffSummary.
  ///
  /// In es, this message translates to:
  /// **'Se necesita un documento vacío y los mismos idiomas del proyecto. Algunos textos pueden quedar ocultos o no editables. La compatibilidad con memoQ y Wordfast no está certificada. Conserva una copia del archivo original.'**
  String get protectedXliffSummary;

  /// No description provided for @showDetails.
  ///
  /// In es, this message translates to:
  /// **'Ver detalles'**
  String get showDetails;

  /// No description provided for @protectedXliffWarning.
  ///
  /// In es, this message translates to:
  /// **'Solo se admiten XLIFF 2.0 con códigos ph, pc, mrk y pares sc/ec dentro de un segmento, o XLIFF 1.2 sin segmentación con g, x, ph, mrk, it y pares bpt/ept y bx/ex con rid. El subflujo sub se conserva sin editar dentro de ph, bpt, ept o it: puede contener texto traducible que no aparecerá en el editor. Al confirmar o exportar cambios se comprueba que el contenido de mrk protegido o no traducible coincida con el original; se permite conservar sin cambios un destino anterior distinto. No se admiten restricciones de reordenamiento. Se requiere un documento vacío y los idiomas exactos del proyecto. Otros códigos se rechazan. Las variantes de memoQ y Wordfast no están certificadas. El original se conserva para exportarlo; guarda también una copia.'**
  String get protectedXliffWarning;

  /// No description provided for @chooseFile.
  ///
  /// In es, this message translates to:
  /// **'Elegir archivo'**
  String get chooseFile;

  /// No description provided for @chooseXliff.
  ///
  /// In es, this message translates to:
  /// **'Elegir XLIFF 1.2 o 2.0'**
  String get chooseXliff;

  /// No description provided for @xliffTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El XLIFF supera 8 MB.'**
  String get xliffTooLarge;

  /// No description provided for @protectedXliffImported.
  ///
  /// In es, this message translates to:
  /// **'Se importaron {count} segmentos XLIFF protegidos.'**
  String protectedXliffImported(int count);

  /// No description provided for @protectedXliffImportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar el XLIFF: {error}'**
  String protectedXliffImportError(String error);

  /// No description provided for @protectedXliffExportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo exportar el XLIFF: {error}'**
  String protectedXliffExportError(String error);

  /// No description provided for @scriptExportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo exportar el guion: {error}'**
  String scriptExportError(String error);

  /// No description provided for @corrector.
  ///
  /// In es, this message translates to:
  /// **'Corrector'**
  String get corrector;

  /// No description provided for @spellCheckError.
  ///
  /// In es, this message translates to:
  /// **'Error del corrector: {error}'**
  String spellCheckError(String error);

  /// No description provided for @selectSegmentForProposals.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un segmento para ver sus propuestas.'**
  String get selectSegmentForProposals;

  /// No description provided for @selectSegmentForNotes.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un segmento para ver sus notas.'**
  String get selectSegmentForNotes;

  /// No description provided for @segmentNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas · segmento #{number}'**
  String segmentNotes(int number);

  /// No description provided for @bilingualEditor.
  ///
  /// In es, this message translates to:
  /// **'Editor bilingüe'**
  String get bilingualEditor;

  /// No description provided for @confirmedSegmentCount.
  ///
  /// In es, this message translates to:
  /// **'{translated} / {total} segmentos confirmados'**
  String confirmedSegmentCount(int translated, int total);

  /// No description provided for @saveAllDrafts.
  ///
  /// In es, this message translates to:
  /// **'Guardar todos los borradores (Ctrl+S)'**
  String get saveAllDrafts;

  /// No description provided for @showAllSegments.
  ///
  /// In es, this message translates to:
  /// **'Mostrar todos los segmentos'**
  String get showAllSegments;

  /// No description provided for @focusMode.
  ///
  /// In es, this message translates to:
  /// **'Modo de enfoque'**
  String get focusMode;

  /// No description provided for @switchToCards.
  ///
  /// In es, this message translates to:
  /// **'Cambiar a tarjetas'**
  String get switchToCards;

  /// No description provided for @switchToCompact.
  ///
  /// In es, this message translates to:
  /// **'Cambiar a vista compacta'**
  String get switchToCompact;

  /// No description provided for @allStatuses.
  ///
  /// In es, this message translates to:
  /// **'Todos los estados'**
  String get allStatuses;

  /// No description provided for @ignored.
  ///
  /// In es, this message translates to:
  /// **'Ignorados'**
  String get ignored;

  /// No description provided for @emptyDocument.
  ///
  /// In es, this message translates to:
  /// **'Este documento todavía no tiene segmentos.'**
  String get emptyDocument;

  /// No description provided for @statusPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get statusPending;

  /// No description provided for @statusInProgress.
  ///
  /// In es, this message translates to:
  /// **'En progreso'**
  String get statusInProgress;

  /// No description provided for @statusTranslated.
  ///
  /// In es, this message translates to:
  /// **'Traducido'**
  String get statusTranslated;

  /// No description provided for @statusReviewed.
  ///
  /// In es, this message translates to:
  /// **'Revisado'**
  String get statusReviewed;

  /// No description provided for @operationError.
  ///
  /// In es, this message translates to:
  /// **'Error en la operación: {error}'**
  String operationError(String error);

  /// No description provided for @detectedTextReview.
  ///
  /// In es, this message translates to:
  /// **'Revisar texto detectado'**
  String get detectedTextReview;

  /// No description provided for @detectedSegmentsSummary.
  ///
  /// In es, this message translates to:
  /// **'{count} segmentos detectados. Corrige el texto, une líneas de la misma página o elimina las que no quieras importar.'**
  String detectedSegmentsSummary(int count);

  /// No description provided for @groupSimilarLines.
  ///
  /// In es, this message translates to:
  /// **'Agrupar líneas similares'**
  String get groupSimilarLines;

  /// No description provided for @undoGrouping.
  ///
  /// In es, this message translates to:
  /// **'Deshacer agrupación'**
  String get undoGrouping;

  /// No description provided for @failedOcrPages.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer {count} página(s)'**
  String failedOcrPages(int count);

  /// No description provided for @emptyOcrReview.
  ///
  /// In es, this message translates to:
  /// **'No hay texto OCR para importar.'**
  String get emptyOcrReview;

  /// No description provided for @mergeWithPreviousSegment.
  ///
  /// In es, this message translates to:
  /// **'Unir con el segmento anterior'**
  String get mergeWithPreviousSegment;

  /// No description provided for @removeDetectedSegment.
  ///
  /// In es, this message translates to:
  /// **'Quitar segmento detectado'**
  String get removeDetectedSegment;

  /// No description provided for @sourceText.
  ///
  /// In es, this message translates to:
  /// **'Texto de origen'**
  String get sourceText;

  /// No description provided for @createSegments.
  ///
  /// In es, this message translates to:
  /// **'Crear segmentos'**
  String get createSegments;

  /// No description provided for @mergedLinesNotice.
  ///
  /// In es, this message translates to:
  /// **'Se agruparon {count} líneas. Revisa el resultado.'**
  String mergedLinesNotice(int count);

  /// No description provided for @visualContext.
  ///
  /// In es, this message translates to:
  /// **'Contexto visual'**
  String get visualContext;

  /// No description provided for @noVisualPages.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay páginas visuales.'**
  String get noVisualPages;

  /// No description provided for @addFiles.
  ///
  /// In es, this message translates to:
  /// **'Agregar archivos'**
  String get addFiles;

  /// No description provided for @visualOptions.
  ///
  /// In es, this message translates to:
  /// **'Opciones visuales'**
  String get visualOptions;

  /// No description provided for @extractText.
  ///
  /// In es, this message translates to:
  /// **'Extraer texto'**
  String get extractText;

  /// No description provided for @exportVisualPdf.
  ///
  /// In es, this message translates to:
  /// **'Exportar PDF visual'**
  String get exportVisualPdf;

  /// No description provided for @deletePage.
  ///
  /// In es, this message translates to:
  /// **'Eliminar página'**
  String get deletePage;

  /// No description provided for @showLinkedTranslations.
  ///
  /// In es, this message translates to:
  /// **'Superponer traducciones'**
  String get showLinkedTranslations;

  /// No description provided for @hideLinkedTranslations.
  ///
  /// In es, this message translates to:
  /// **'Ocultar traducciones'**
  String get hideLinkedTranslations;

  /// No description provided for @showOverlaySwitch.
  ///
  /// In es, this message translates to:
  /// **'Superponer traducciones vinculadas'**
  String get showOverlaySwitch;

  /// No description provided for @visualLayoutMode.
  ///
  /// In es, this message translates to:
  /// **'Modo de maquetación'**
  String get visualLayoutMode;

  /// No description provided for @visualLayoutComic.
  ///
  /// In es, this message translates to:
  /// **'Cómic / manga'**
  String get visualLayoutComic;

  /// No description provided for @visualLayoutDocument.
  ///
  /// In es, this message translates to:
  /// **'Documento'**
  String get visualLayoutDocument;

  /// No description provided for @visualDocumentHint.
  ///
  /// In es, this message translates to:
  /// **'Usa regiones rectangulares vinculadas o las coordenadas del texto extraído. Revisa cada página: las áreas sin ubicación, superpuestas o demasiado pequeñas conservan el original.'**
  String get visualDocumentHint;

  /// No description provided for @visualDocumentStatus.
  ///
  /// In es, this message translates to:
  /// **'Documento: {placed} áreas listas; {overflow} no caben; {unplaced} segmentos sin área utilizable.'**
  String visualDocumentStatus(int placed, int overflow, int unplaced);

  /// No description provided for @visualDocumentMissing.
  ///
  /// In es, this message translates to:
  /// **'La página no está asociada a un documento.'**
  String get visualDocumentMissing;

  /// No description provided for @visualDocumentPdfWarning.
  ///
  /// In es, this message translates to:
  /// **'Se exportarán imágenes con las traducciones colocadas en regiones rectangulares vinculadas o coordenadas del texto extraído. Las áreas que no sean utilizables conservarán el original. El PDF no conservará texto seleccionable, enlaces ni la estructura original. El fondo puede tapar dibujos o dejar visible texto original; revisa cada página y no lo uses para ocultar información confidencial.'**
  String get visualDocumentPdfWarning;

  /// No description provided for @drawRegion.
  ///
  /// In es, this message translates to:
  /// **'Dibujar región'**
  String get drawRegion;

  /// No description provided for @dragOnImage.
  ///
  /// In es, this message translates to:
  /// **'Arrastra sobre la imagen'**
  String get dragOnImage;

  /// No description provided for @freeform.
  ///
  /// In es, this message translates to:
  /// **'Forma libre'**
  String get freeform;

  /// No description provided for @magneticLassoPreparing.
  ///
  /// In es, this message translates to:
  /// **'Preparando lazo…'**
  String get magneticLassoPreparing;

  /// No description provided for @magneticLasso.
  ///
  /// In es, this message translates to:
  /// **'Lazo magnético'**
  String get magneticLasso;

  /// No description provided for @magneticLassoHint.
  ///
  /// In es, this message translates to:
  /// **'Traza cerca del borde; revisa el resultado.'**
  String get magneticLassoHint;

  /// No description provided for @zoomOut.
  ///
  /// In es, this message translates to:
  /// **'Reducir zoom'**
  String get zoomOut;

  /// No description provided for @zoomIn.
  ///
  /// In es, this message translates to:
  /// **'Ampliar zoom'**
  String get zoomIn;

  /// No description provided for @fitViewer.
  ///
  /// In es, this message translates to:
  /// **'Ajustar al visor'**
  String get fitViewer;

  /// No description provided for @regionsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} regiones'**
  String regionsCount(int count);

  /// No description provided for @emptyRegionHint.
  ///
  /// In es, this message translates to:
  /// **'Activa “Dibujar región” y arrastra sobre la página.'**
  String get emptyRegionHint;

  /// No description provided for @numberedRegion.
  ///
  /// In es, this message translates to:
  /// **'Región {number}'**
  String numberedRegion(int number);

  /// No description provided for @deleteRegion.
  ///
  /// In es, this message translates to:
  /// **'Eliminar región'**
  String get deleteRegion;

  /// No description provided for @linkSegments.
  ///
  /// In es, this message translates to:
  /// **'Vincular segmentos'**
  String get linkSegments;

  /// No description provided for @editContour.
  ///
  /// In es, this message translates to:
  /// **'Editar contorno'**
  String get editContour;

  /// No description provided for @moveUp.
  ///
  /// In es, this message translates to:
  /// **'Subir'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In es, this message translates to:
  /// **'Bajar'**
  String get moveDown;

  /// No description provided for @navigate.
  ///
  /// In es, this message translates to:
  /// **'Navegar'**
  String get navigate;

  /// No description provided for @polygonEditHint.
  ///
  /// In es, this message translates to:
  /// **'Toca o arrastra un punto. Para acercar y desplazar la imagen, activa Navegar; desactívalo para editar.'**
  String get polygonEditHint;

  /// No description provided for @addPoint.
  ///
  /// In es, this message translates to:
  /// **'Añadir punto'**
  String get addPoint;

  /// No description provided for @removePoint.
  ///
  /// In es, this message translates to:
  /// **'Eliminar punto'**
  String get removePoint;

  /// No description provided for @noPointSelected.
  ///
  /// In es, this message translates to:
  /// **'{count} puntos · ninguno seleccionado'**
  String noPointSelected(int count);

  /// No description provided for @selectedPoint.
  ///
  /// In es, this message translates to:
  /// **'Punto {selected} de {count}'**
  String selectedPoint(int selected, int count);

  /// No description provided for @saveContour.
  ///
  /// In es, this message translates to:
  /// **'Guardar contorno'**
  String get saveContour;

  /// No description provided for @openImageError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la imagen: {error}'**
  String openImageError(String error);

  /// No description provided for @saveContourError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el contorno: {error}'**
  String saveContourError(String error);

  /// No description provided for @insertTag.
  ///
  /// In es, this message translates to:
  /// **'Insertar tag:'**
  String get insertTag;

  /// No description provided for @selectWholeTag.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el tag completo, no una parte.'**
  String get selectWholeTag;

  /// No description provided for @deleteSegmentPermanently.
  ///
  /// In es, this message translates to:
  /// **'Eliminar segmento definitivamente'**
  String get deleteSegmentPermanently;

  /// No description provided for @deleteSegmentWarning.
  ///
  /// In es, this message translates to:
  /// **'Se eliminarán el texto original, la traducción y los datos editoriales vinculados, y se limpiará el historial de deshacer del documento. Esta acción no se puede deshacer.'**
  String get deleteSegmentWarning;

  /// No description provided for @suggestionsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las sugerencias: {error}'**
  String suggestionsLoadError(String error);

  /// No description provided for @loadingSuggestions.
  ///
  /// In es, this message translates to:
  /// **'Cargando sugerencias...'**
  String get loadingSuggestions;

  /// No description provided for @glossaryHeading.
  ///
  /// In es, this message translates to:
  /// **'GLOSARIO'**
  String get glossaryHeading;

  /// No description provided for @memoryHeading.
  ///
  /// In es, this message translates to:
  /// **'MEMORIA DE TRADUCCIÓN'**
  String get memoryHeading;

  /// No description provided for @showMoreSuggestions.
  ///
  /// In es, this message translates to:
  /// **'Ver todas las sugerencias'**
  String get showMoreSuggestions;

  /// No description provided for @showFewerSuggestions.
  ///
  /// In es, this message translates to:
  /// **'Mostrar menos sugerencias'**
  String get showFewerSuggestions;

  /// No description provided for @insertSuggestionHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una sugerencia para insertarla en el cursor.'**
  String get insertSuggestionHint;

  /// No description provided for @confirmationHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirmaciones de #{number}'**
  String confirmationHistoryTitle(int number);

  /// No description provided for @noConfirmedVersions.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay versiones confirmadas.'**
  String get noConfirmedVersions;

  /// No description provided for @versionNumber.
  ///
  /// In es, this message translates to:
  /// **'Versión {number}'**
  String versionNumber(int number);

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @splitSegmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Dividir segmento #{number}'**
  String splitSegmentTitle(int number);

  /// No description provided for @splitSegmentHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe una parte por línea. El segmento original y su historial se conservarán para poder deshacer esta operación.'**
  String get splitSegmentHint;

  /// No description provided for @sourceTextParts.
  ///
  /// In es, this message translates to:
  /// **'Partes del texto original'**
  String get sourceTextParts;

  /// No description provided for @partsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} partes'**
  String partsCount(int count);

  /// No description provided for @previewAndSplit.
  ///
  /// In es, this message translates to:
  /// **'Previsualizar y dividir'**
  String get previewAndSplit;

  /// No description provided for @confirmSplit.
  ///
  /// In es, this message translates to:
  /// **'Confirmar división'**
  String get confirmSplit;

  /// No description provided for @back.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get back;

  /// No description provided for @split.
  ///
  /// In es, this message translates to:
  /// **'Dividir'**
  String get split;

  /// No description provided for @selectSegment.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar segmento {number}'**
  String selectSegment(int number);

  /// No description provided for @translation.
  ///
  /// In es, this message translates to:
  /// **'Traducción'**
  String get translation;

  /// No description provided for @writeTranslation.
  ///
  /// In es, this message translates to:
  /// **'Escribe una traducción...'**
  String get writeTranslation;

  /// No description provided for @confirmTranslation.
  ///
  /// In es, this message translates to:
  /// **'Confirmar traducción'**
  String get confirmTranslation;

  /// No description provided for @confirmationHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial de confirmaciones'**
  String get confirmationHistory;

  /// No description provided for @ignoreSegment.
  ///
  /// In es, this message translates to:
  /// **'Ignorar segmento'**
  String get ignoreSegment;

  /// No description provided for @restoreSegment.
  ///
  /// In es, this message translates to:
  /// **'Restaurar segmento'**
  String get restoreSegment;

  /// No description provided for @deletePermanently.
  ///
  /// In es, this message translates to:
  /// **'Eliminar definitivamente'**
  String get deletePermanently;

  /// No description provided for @saveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar: {error}'**
  String saveError(String error);

  /// No description provided for @splitSegment.
  ///
  /// In es, this message translates to:
  /// **'Dividir segmento'**
  String get splitSegment;

  /// No description provided for @originalHeading.
  ///
  /// In es, this message translates to:
  /// **'ORIGINAL'**
  String get originalHeading;

  /// No description provided for @moreSegmentActions.
  ///
  /// In es, this message translates to:
  /// **'Más acciones del segmento'**
  String get moreSegmentActions;

  /// No description provided for @draftPending.
  ///
  /// In es, this message translates to:
  /// **'Cambios pendientes'**
  String get draftPending;

  /// No description provided for @draftSaved.
  ///
  /// In es, this message translates to:
  /// **'Guardado'**
  String get draftSaved;

  /// No description provided for @confirmAndNext.
  ///
  /// In es, this message translates to:
  /// **'Confirmar y siguiente'**
  String get confirmAndNext;

  /// No description provided for @saving.
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get saving;

  /// No description provided for @review.
  ///
  /// In es, this message translates to:
  /// **'Revisar'**
  String get review;

  /// No description provided for @confirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirm;

  /// No description provided for @alignmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Alinear documentos'**
  String get alignmentTitle;

  /// No description provided for @alignmentInstructions.
  ///
  /// In es, this message translates to:
  /// **'Cada línea TXT/PDF o párrafo DOCX no vacío forma una unidad. La correspondencia inicial es por orden, no automática: revisa y marca cada par. Puedes editar, insertar espacios, unir o descartar líneas. Para dividir una línea, introduce un salto y usa Dividir.'**
  String get alignmentInstructions;

  /// No description provided for @reviewedPairsCount.
  ///
  /// In es, this message translates to:
  /// **'Pares revisados: {reviewed} / {total}'**
  String reviewedPairsCount(int reviewed, int total);

  /// No description provided for @pairReviewed.
  ///
  /// In es, this message translates to:
  /// **'Par {number} revisado'**
  String pairReviewed(int number);

  /// No description provided for @originalLanguage.
  ///
  /// In es, this message translates to:
  /// **'Original ({language})'**
  String originalLanguage(String language);

  /// No description provided for @translationLanguage.
  ///
  /// In es, this message translates to:
  /// **'Traducción ({language})'**
  String translationLanguage(String language);

  /// No description provided for @importReviewedPairs.
  ///
  /// In es, this message translates to:
  /// **'Importar pares revisados'**
  String get importReviewedPairs;

  /// No description provided for @discardLine.
  ///
  /// In es, this message translates to:
  /// **'Descartar línea'**
  String get discardLine;

  /// No description provided for @discardLineWarning.
  ///
  /// In es, this message translates to:
  /// **'Esta línea no se importará a la memoria. El archivo original no se modificará.'**
  String get discardLineWarning;

  /// No description provided for @discard.
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get discard;

  /// No description provided for @incompletePair.
  ///
  /// In es, this message translates to:
  /// **'El par {number} está incompleto. Alinea o descarta las líneas sobrantes antes de importar.'**
  String incompletePair(int number);

  /// No description provided for @reviewPairFirst.
  ///
  /// In es, this message translates to:
  /// **'Revisa y marca el par {number} antes de importar.'**
  String reviewPairFirst(int number);

  /// No description provided for @noPairsToImport.
  ///
  /// In es, this message translates to:
  /// **'No hay pares para importar.'**
  String get noPairsToImport;

  /// No description provided for @tooManyPairs.
  ///
  /// In es, this message translates to:
  /// **'Se pueden importar hasta 5000 pares a la vez.'**
  String get tooManyPairs;

  /// No description provided for @missingLine.
  ///
  /// In es, this message translates to:
  /// **'{label}: sin línea'**
  String missingLine(String label);

  /// No description provided for @insertBlankIn.
  ///
  /// In es, this message translates to:
  /// **'Insertar espacio en {label}'**
  String insertBlankIn(String label);

  /// No description provided for @mergeNextIn.
  ///
  /// In es, this message translates to:
  /// **'Unir con siguiente en {label}'**
  String mergeNextIn(String label);

  /// No description provided for @splitLineIn.
  ///
  /// In es, this message translates to:
  /// **'Dividir en salto de línea en {label}'**
  String splitLineIn(String label);

  /// No description provided for @removeLineIn.
  ///
  /// In es, this message translates to:
  /// **'Quitar línea o espacio en {label}'**
  String removeLineIn(String label);

  /// No description provided for @splitNeedsText.
  ///
  /// In es, this message translates to:
  /// **'Escribe texto a ambos lados del salto de línea.'**
  String get splitNeedsText;

  /// No description provided for @glossaries.
  ///
  /// In es, this message translates to:
  /// **'Glosarios'**
  String get glossaries;

  /// No description provided for @memories.
  ///
  /// In es, this message translates to:
  /// **'Memorias'**
  String get memories;

  /// No description provided for @translationResources.
  ///
  /// In es, this message translates to:
  /// **'Recursos de traduccion'**
  String get translationResources;

  /// No description provided for @done.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get done;

  /// No description provided for @newGlossary.
  ///
  /// In es, this message translates to:
  /// **'Nuevo glosario'**
  String get newGlossary;

  /// No description provided for @glossaryName.
  ///
  /// In es, this message translates to:
  /// **'Nombre del glosario'**
  String get glossaryName;

  /// No description provided for @resourceLibrariesHint.
  ///
  /// In es, this message translates to:
  /// **'Bibliotecas reutilizables para este par de idiomas.'**
  String get resourceLibrariesHint;

  /// No description provided for @emptyGlossaries.
  ///
  /// In es, this message translates to:
  /// **'Crea tu primer glosario compartido.'**
  String get emptyGlossaries;

  /// No description provided for @differentLanguages.
  ///
  /// In es, this message translates to:
  /// **'Idiomas distintos'**
  String get differentLanguages;

  /// No description provided for @projectPriority.
  ///
  /// In es, this message translates to:
  /// **'Prioridad en este proyecto'**
  String get projectPriority;

  /// No description provided for @noTerms.
  ///
  /// In es, this message translates to:
  /// **'Aun no hay terminos.'**
  String get noTerms;

  /// No description provided for @deleteTerm.
  ///
  /// In es, this message translates to:
  /// **'Eliminar termino'**
  String get deleteTerm;

  /// No description provided for @shownTerms.
  ///
  /// In es, this message translates to:
  /// **'Se muestran 80 de {count} terminos.'**
  String shownTerms(int count);

  /// No description provided for @addTerm.
  ///
  /// In es, this message translates to:
  /// **'Agregar termino'**
  String get addTerm;

  /// No description provided for @exportTsv.
  ///
  /// In es, this message translates to:
  /// **'Exportar TSV'**
  String get exportTsv;

  /// No description provided for @deleteLibrary.
  ///
  /// In es, this message translates to:
  /// **'Eliminar biblioteca'**
  String get deleteLibrary;

  /// No description provided for @newTranslationMemory.
  ///
  /// In es, this message translates to:
  /// **'Nueva memoria de traduccion'**
  String get newTranslationMemory;

  /// No description provided for @name.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// No description provided for @newMemory.
  ///
  /// In es, this message translates to:
  /// **'Nueva memoria'**
  String get newMemory;

  /// No description provided for @memoryHint.
  ///
  /// In es, this message translates to:
  /// **'Las confirmaciones alimentan las memorias activas de este proyecto.'**
  String get memoryHint;

  /// No description provided for @emptyMemories.
  ///
  /// In es, this message translates to:
  /// **'Crea una memoria para reutilizar traducciones.'**
  String get emptyMemories;

  /// No description provided for @savedPairs.
  ///
  /// In es, this message translates to:
  /// **'{count} pares guardados'**
  String savedPairs(int count);

  /// No description provided for @memoryDeduplicationHint.
  ///
  /// In es, this message translates to:
  /// **'Se conservan variantes distintas; los pares exactos se deduplican.'**
  String get memoryDeduplicationHint;

  /// No description provided for @alignParallelDocuments.
  ///
  /// In es, this message translates to:
  /// **'Alinear documentos TXT/DOCX/PDF'**
  String get alignParallelDocuments;

  /// No description provided for @preferredEquivalent.
  ///
  /// In es, this message translates to:
  /// **'Equivalente preferido'**
  String get preferredEquivalent;

  /// No description provided for @alternativesSeparated.
  ///
  /// In es, this message translates to:
  /// **'Alternativas (separadas con |)'**
  String get alternativesSeparated;

  /// No description provided for @optionalNote.
  ///
  /// In es, this message translates to:
  /// **'Nota opcional'**
  String get optionalNote;

  /// No description provided for @exportGlossary.
  ///
  /// In es, this message translates to:
  /// **'Exportar glosario'**
  String get exportGlossary;

  /// No description provided for @tsvWithAlternatives.
  ///
  /// In es, this message translates to:
  /// **'TSV (con alternativas)'**
  String get tsvWithAlternatives;

  /// No description provided for @tbxWithoutAlternatives.
  ///
  /// In es, this message translates to:
  /// **'TBX-Basic (omite términos alternativos)'**
  String get tbxWithoutAlternatives;

  /// No description provided for @exportMemory.
  ///
  /// In es, this message translates to:
  /// **'Exportar memoria'**
  String get exportMemory;

  /// No description provided for @importTermsQuestion.
  ///
  /// In es, this message translates to:
  /// **'Importar {count} terminos desde {file}?'**
  String importTermsQuestion(int count, String file);

  /// No description provided for @importPairsQuestion.
  ///
  /// In es, this message translates to:
  /// **'Importar {count} pares desde {file}?'**
  String importPairsQuestion(int count, String file);

  /// No description provided for @termsAdded.
  ///
  /// In es, this message translates to:
  /// **'Se agregaron {count} terminos nuevos.'**
  String termsAdded(int count);

  /// No description provided for @pairsAdded.
  ///
  /// In es, this message translates to:
  /// **'Se agregaron {count} pares nuevos.'**
  String pairsAdded(int count);

  /// No description provided for @pairsAddedDeduplicated.
  ///
  /// In es, this message translates to:
  /// **'Se agregaron {count} pares nuevos; los duplicados se omitieron.'**
  String pairsAddedDeduplicated(int count);

  /// No description provided for @glossaryImportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar el glosario: {error}'**
  String glossaryImportError(String error);

  /// No description provided for @glossaryExportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo exportar el glosario: {error}'**
  String glossaryExportError(String error);

  /// No description provided for @memoryImportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar la memoria: {error}'**
  String memoryImportError(String error);

  /// No description provided for @memoryExportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo exportar la memoria: {error}'**
  String memoryExportError(String error);

  /// No description provided for @parallelImportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron importar los documentos paralelos: {error}'**
  String parallelImportError(String error);

  /// No description provided for @glossaryFileTypeError.
  ///
  /// In es, this message translates to:
  /// **'Para glosarios selecciona TBX o un archivo CSV/TSV.'**
  String get glossaryFileTypeError;

  /// No description provided for @glossaryColumnsError.
  ///
  /// In es, this message translates to:
  /// **'El archivo debe tener texto original y equivalente en dos columnas.'**
  String get glossaryColumnsError;

  /// No description provided for @noTermsToImport.
  ///
  /// In es, this message translates to:
  /// **'No hay terminos para importar.'**
  String get noTermsToImport;

  /// No description provided for @memoryFileTypeError.
  ///
  /// In es, this message translates to:
  /// **'TBX contiene términos; para la memoria usa TMX, XLIFF, CSV o TSV.'**
  String get memoryFileTypeError;

  /// No description provided for @memoryColumnsError.
  ///
  /// In es, this message translates to:
  /// **'El archivo debe tener una columna de texto original y otra de traduccion.'**
  String get memoryColumnsError;

  /// No description provided for @parallelFileSizeError.
  ///
  /// In es, this message translates to:
  /// **'El archivo supera el límite de tamaño (TXT: 2 MB; DOCX/PDF: 16 MB).'**
  String get parallelFileSizeError;

  /// No description provided for @extractingPdfText.
  ///
  /// In es, this message translates to:
  /// **'Extrayendo texto PDF'**
  String get extractingPdfText;

  /// No description provided for @selectSourceDocument.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el documento original ({language})'**
  String selectSourceDocument(String language);

  /// No description provided for @selectTranslatedDocument.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el documento traducido ({language})'**
  String selectTranslatedDocument(String language);

  /// No description provided for @extractionLimitations.
  ///
  /// In es, this message translates to:
  /// **'Limitaciones de extracción'**
  String get extractionLimitations;

  /// No description provided for @reviewAlignment.
  ///
  /// In es, this message translates to:
  /// **'Revisar alineación'**
  String get reviewAlignment;

  /// No description provided for @confirmImport.
  ///
  /// In es, this message translates to:
  /// **'Confirmar importacion'**
  String get confirmImport;

  /// No description provided for @exactDuplicatesSkipped.
  ///
  /// In es, this message translates to:
  /// **'Los pares exactos duplicados se omitiran.'**
  String get exactDuplicatesSkipped;

  /// No description provided for @duplicatesInFile.
  ///
  /// In es, this message translates to:
  /// **'Duplicados en el archivo: {count}.'**
  String duplicatesInFile(int count);

  /// No description provided for @conflictsInFile.
  ///
  /// In es, this message translates to:
  /// **'Conflictos (mismo origen con destinos distintos): {count}; se conservarán ambos destinos.'**
  String conflictsInFile(int count);

  /// No description provided for @addSourceSegments.
  ///
  /// In es, this message translates to:
  /// **'Agregar segmentos originales'**
  String get addSourceSegments;

  /// No description provided for @pasteSegmentsHint.
  ///
  /// In es, this message translates to:
  /// **'Pega texto: cada linea no vacia se convertira en un segmento.'**
  String get pasteSegmentsHint;

  /// No description provided for @exampleLines.
  ///
  /// In es, this message translates to:
  /// **'Primera linea\nSegunda linea\nTercera linea'**
  String get exampleLines;

  /// No description provided for @adding.
  ///
  /// In es, this message translates to:
  /// **'Agregando...'**
  String get adding;

  /// No description provided for @markReviewed.
  ///
  /// In es, this message translates to:
  /// **'Marcar como revisado'**
  String get markReviewed;

  /// No description provided for @optionalReviewer.
  ///
  /// In es, this message translates to:
  /// **'Revisor (opcional)'**
  String get optionalReviewer;

  /// No description provided for @optionalReviewNote.
  ///
  /// In es, this message translates to:
  /// **'Nota (opcional)'**
  String get optionalReviewNote;

  /// No description provided for @visibleSegments.
  ///
  /// In es, this message translates to:
  /// **'{count} segmentos visibles'**
  String visibleSegments(int count);

  /// No description provided for @format.
  ///
  /// In es, this message translates to:
  /// **'Formato'**
  String get format;

  /// No description provided for @currentTranslation.
  ///
  /// In es, this message translates to:
  /// **'Traduccion actual'**
  String get currentTranslation;

  /// No description provided for @segmentStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado del segmento'**
  String get segmentStatus;

  /// No description provided for @xliffTextOnlyExportWarning.
  ///
  /// In es, this message translates to:
  /// **'Se exportan fuente y traducción; notas, estados y metadatos de Kotoba no se incluyen.'**
  String get xliffTextOnlyExportWarning;

  /// No description provided for @saveFile.
  ///
  /// In es, this message translates to:
  /// **'Guardar archivo'**
  String get saveFile;

  /// No description provided for @customCsv.
  ///
  /// In es, this message translates to:
  /// **'CSV personalizado'**
  String get customCsv;

  /// No description provided for @customTsv.
  ///
  /// In es, this message translates to:
  /// **'TSV personalizado'**
  String get customTsv;

  /// No description provided for @importedStructure.
  ///
  /// In es, this message translates to:
  /// **'Estructura del archivo importado'**
  String get importedStructure;

  /// No description provided for @photoshopTsv.
  ///
  /// In es, this message translates to:
  /// **'Photoshop · TSV para script'**
  String get photoshopTsv;

  /// No description provided for @importTranslationData.
  ///
  /// In es, this message translates to:
  /// **'Importar datos de traducción'**
  String get importTranslationData;

  /// No description provided for @importFileTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El archivo no puede superar 32 MB.'**
  String get importFileTooLarge;

  /// No description provided for @invalidUtf8Preview.
  ///
  /// In es, this message translates to:
  /// **'Algunos caracteres no son UTF-8 válido. Revisa la vista previa antes de importar.'**
  String get invalidUtf8Preview;

  /// No description provided for @columnNumber.
  ///
  /// In es, this message translates to:
  /// **'Columna {number}'**
  String columnNumber(int number);

  /// No description provided for @coordinatesNeedFour.
  ///
  /// In es, this message translates to:
  /// **'Las coordenadas OCR requieren las cuatro columnas x, y, w y h.'**
  String get coordinatesNeedFour;

  /// No description provided for @invalidCoordinate.
  ///
  /// In es, this message translates to:
  /// **'Coordenada OCR no numérica: {value}'**
  String invalidCoordinate(String value);

  /// No description provided for @sourceColumnRequired.
  ///
  /// In es, this message translates to:
  /// **'No se asignó una columna como Texto de origen. Desplázate horizontalmente por la tabla y asigna esa función a la columna que contiene el texto original (por ejemplo, “Japonés”). Las columnas Tomo, Capítulo, Página y Globo solo contienen metadatos.'**
  String get sourceColumnRequired;

  /// No description provided for @importCancelled.
  ///
  /// In es, this message translates to:
  /// **'La importación se canceló y no se guardaron cambios.'**
  String get importCancelled;

  /// No description provided for @importSegmentsMetadata.
  ///
  /// In es, this message translates to:
  /// **'Importar segmentos y metadatos'**
  String get importSegmentsMetadata;

  /// No description provided for @columnMappingHint.
  ///
  /// In es, this message translates to:
  /// **'Asigna una función a cada columna. Las páginas vacías heredan la última página no vacía.'**
  String get columnMappingHint;

  /// No description provided for @chooseSegmentFile.
  ///
  /// In es, this message translates to:
  /// **'Elegir archivo TXT, CSV, TSV, XLSX, XLS o XLIFF'**
  String get chooseSegmentFile;

  /// No description provided for @spreadsheet.
  ///
  /// In es, this message translates to:
  /// **'Hoja de cálculo'**
  String get spreadsheet;

  /// No description provided for @firstRowHeaders.
  ///
  /// In es, this message translates to:
  /// **'La primera fila contiene encabezados'**
  String get firstRowHeaders;

  /// No description provided for @previewRows.
  ///
  /// In es, this message translates to:
  /// **'Vista previa: {preview} filas de {total}. Las vacías o sin texto de origen se omiten.'**
  String previewRows(int preview, int total);

  /// No description provided for @rowsRead.
  ///
  /// In es, this message translates to:
  /// **'{count} filas leídas (las vacías o sin texto de origen se omiten)'**
  String rowsRead(int count);

  /// No description provided for @processingRow.
  ///
  /// In es, this message translates to:
  /// **'Procesando fila {current} de {total}'**
  String processingRow(int current, int total);

  /// No description provided for @cancelImport.
  ///
  /// In es, this message translates to:
  /// **'Cancelar importación'**
  String get cancelImport;

  /// No description provided for @importing.
  ///
  /// In es, this message translates to:
  /// **'Importando...'**
  String get importing;

  /// No description provided for @ignore.
  ///
  /// In es, this message translates to:
  /// **'Ignorar'**
  String get ignore;

  /// No description provided for @sourceColumn.
  ///
  /// In es, this message translates to:
  /// **'Texto de origen'**
  String get sourceColumn;

  /// No description provided for @volume.
  ///
  /// In es, this message translates to:
  /// **'Tomo'**
  String get volume;

  /// No description provided for @chapter.
  ///
  /// In es, this message translates to:
  /// **'Capítulo'**
  String get chapter;

  /// No description provided for @bubble.
  ///
  /// In es, this message translates to:
  /// **'Globo'**
  String get bubble;

  /// No description provided for @proposal.
  ///
  /// In es, this message translates to:
  /// **'Propuesta'**
  String get proposal;

  /// No description provided for @note.
  ///
  /// In es, this message translates to:
  /// **'Nota'**
  String get note;

  /// No description provided for @character.
  ///
  /// In es, this message translates to:
  /// **'Personaje'**
  String get character;

  /// No description provided for @coordinateX.
  ///
  /// In es, this message translates to:
  /// **'Coordenada X'**
  String get coordinateX;

  /// No description provided for @coordinateY.
  ///
  /// In es, this message translates to:
  /// **'Coordenada Y'**
  String get coordinateY;

  /// No description provided for @ocrWidth.
  ///
  /// In es, this message translates to:
  /// **'Ancho OCR'**
  String get ocrWidth;

  /// No description provided for @ocrHeight.
  ///
  /// In es, this message translates to:
  /// **'Alto OCR'**
  String get ocrHeight;

  /// No description provided for @proposalsForSegment.
  ///
  /// In es, this message translates to:
  /// **'Propuestas · segmento #{number}'**
  String proposalsForSegment(int number);

  /// No description provided for @translationProposal.
  ///
  /// In es, this message translates to:
  /// **'Propuesta de traduccion'**
  String get translationProposal;

  /// No description provided for @optionalAuthor.
  ///
  /// In es, this message translates to:
  /// **'Autor (opcional)'**
  String get optionalAuthor;

  /// No description provided for @propose.
  ///
  /// In es, this message translates to:
  /// **'Proponer'**
  String get propose;

  /// No description provided for @noProposals.
  ///
  /// In es, this message translates to:
  /// **'Todavia no hay propuestas para este segmento.'**
  String get noProposals;

  /// No description provided for @proposalUsed.
  ///
  /// In es, this message translates to:
  /// **'Usada'**
  String get proposalUsed;

  /// No description provided for @proposalDismissed.
  ///
  /// In es, this message translates to:
  /// **'Descartada'**
  String get proposalDismissed;

  /// No description provided for @useProposal.
  ///
  /// In es, this message translates to:
  /// **'Usar'**
  String get useProposal;

  /// No description provided for @proposalAccepted.
  ///
  /// In es, this message translates to:
  /// **'La propuesta ya es el borrador actual; la revision anterior se conserva.'**
  String get proposalAccepted;

  /// No description provided for @newNote.
  ///
  /// In es, this message translates to:
  /// **'Nueva nota'**
  String get newNote;

  /// No description provided for @editNote.
  ///
  /// In es, this message translates to:
  /// **'Editar nota'**
  String get editNote;

  /// No description provided for @contextualNote.
  ///
  /// In es, this message translates to:
  /// **'Nota contextual'**
  String get contextualNote;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @noContextNotes.
  ///
  /// In es, this message translates to:
  /// **'Aun no hay notas en este contexto.'**
  String get noContextNotes;

  /// No description provided for @noteUpdated.
  ///
  /// In es, this message translates to:
  /// **'Actualizada {date}'**
  String noteUpdated(String date);

  /// No description provided for @deleteNote.
  ///
  /// In es, this message translates to:
  /// **'Eliminar nota'**
  String get deleteNote;

  /// No description provided for @modulesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron leer los modulos: {error}'**
  String modulesLoadError(String error);

  /// No description provided for @modulePauseHint.
  ///
  /// In es, this message translates to:
  /// **'Pausa herramientas sin borrar sus datos. Puedes reactivarlas cuando quieras.'**
  String get modulePauseHint;

  /// No description provided for @moduleEnabled.
  ///
  /// In es, this message translates to:
  /// **'Disponible en este proyecto'**
  String get moduleEnabled;

  /// No description provided for @modulePaused.
  ///
  /// In es, this message translates to:
  /// **'Pausado; los datos permanecen guardados'**
  String get modulePaused;

  /// No description provided for @translationMemories.
  ///
  /// In es, this message translates to:
  /// **'Memorias de traduccion'**
  String get translationMemories;

  /// No description provided for @collectionsAndCharacters.
  ///
  /// In es, this message translates to:
  /// **'Colecciones y personajes'**
  String get collectionsAndCharacters;

  /// No description provided for @contextualNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas contextuales'**
  String get contextualNotes;

  /// No description provided for @editorialProposals.
  ///
  /// In es, this message translates to:
  /// **'Propuestas editoriales'**
  String get editorialProposals;

  /// No description provided for @narrativeCollections.
  ///
  /// In es, this message translates to:
  /// **'Colecciones narrativas'**
  String get narrativeCollections;

  /// No description provided for @narrativeDescription.
  ///
  /// In es, this message translates to:
  /// **'Personajes, alias y relaciones direccionales'**
  String get narrativeDescription;

  /// No description provided for @newNarrativeCollection.
  ///
  /// In es, this message translates to:
  /// **'Nueva coleccion narrativa'**
  String get newNarrativeCollection;

  /// No description provided for @deleteCollection.
  ///
  /// In es, this message translates to:
  /// **'Eliminar coleccion'**
  String get deleteCollection;

  /// No description provided for @deleteCollectionWarning.
  ///
  /// In es, this message translates to:
  /// **'Se eliminaran {name}, sus personajes y relaciones. Las notas de proyecto no se eliminaran.'**
  String deleteCollectionWarning(String name);

  /// No description provided for @shareCanonHint.
  ///
  /// In es, this message translates to:
  /// **'Comparte el mismo canon entre proyectos del mismo par de idiomas.'**
  String get shareCanonHint;

  /// No description provided for @newCollection.
  ///
  /// In es, this message translates to:
  /// **'Nueva coleccion'**
  String get newCollection;

  /// No description provided for @noCollections.
  ///
  /// In es, this message translates to:
  /// **'No hay colecciones todavia.'**
  String get noCollections;

  /// No description provided for @addCharacter.
  ///
  /// In es, this message translates to:
  /// **'Agregar personaje'**
  String get addCharacter;

  /// No description provided for @aliasesCommaSeparated.
  ///
  /// In es, this message translates to:
  /// **'Alias separados por coma'**
  String get aliasesCommaSeparated;

  /// No description provided for @description.
  ///
  /// In es, this message translates to:
  /// **'Descripcion'**
  String get description;

  /// No description provided for @twoCharactersRequired.
  ///
  /// In es, this message translates to:
  /// **'Agrega dos personajes antes de crear una relacion.'**
  String get twoCharactersRequired;

  /// No description provided for @newDirectedRelation.
  ///
  /// In es, this message translates to:
  /// **'Nueva relacion dirigida'**
  String get newDirectedRelation;

  /// No description provided for @from.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get from;

  /// No description provided for @to.
  ///
  /// In es, this message translates to:
  /// **'Hacia'**
  String get to;

  /// No description provided for @relationTypeHint.
  ///
  /// In es, this message translates to:
  /// **'Tipo (por ejemplo, protege a)'**
  String get relationTypeHint;

  /// No description provided for @addAliasFor.
  ///
  /// In es, this message translates to:
  /// **'Agregar alias a {name}'**
  String addAliasFor(String name);

  /// No description provided for @alias.
  ///
  /// In es, this message translates to:
  /// **'Alias'**
  String get alias;

  /// No description provided for @charactersCount.
  ///
  /// In es, this message translates to:
  /// **'{count} personajes'**
  String charactersCount(int count);

  /// No description provided for @relation.
  ///
  /// In es, this message translates to:
  /// **'Relacion'**
  String get relation;

  /// No description provided for @deleteCharacter.
  ///
  /// In es, this message translates to:
  /// **'Eliminar personaje'**
  String get deleteCharacter;

  /// No description provided for @deleteRelation.
  ///
  /// In es, this message translates to:
  /// **'Eliminar relacion'**
  String get deleteRelation;

  /// No description provided for @deleteCollectionAndCharacters.
  ///
  /// In es, this message translates to:
  /// **'Eliminar coleccion y sus personajes'**
  String get deleteCollectionAndCharacters;

  /// No description provided for @pageRange.
  ///
  /// In es, this message translates to:
  /// **'Rango de páginas'**
  String get pageRange;

  /// No description provided for @documentPageCount.
  ///
  /// In es, this message translates to:
  /// **'El documento tiene {count} páginas.'**
  String documentPageCount(int count);

  /// No description provided for @invalidPage.
  ///
  /// In es, this message translates to:
  /// **'Introduce una página válida.'**
  String get invalidPage;

  /// No description provided for @invalidEndPage.
  ///
  /// In es, this message translates to:
  /// **'Introduce una página igual o posterior a Desde.'**
  String get invalidEndPage;

  /// No description provided for @continueAction.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueAction;

  /// No description provided for @visualSyncError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo sincronizar la region visual: {error}'**
  String visualSyncError(String error);

  /// No description provided for @addVisualContext.
  ///
  /// In es, this message translates to:
  /// **'Agregar contexto visual'**
  String get addVisualContext;

  /// No description provided for @fileReadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer {file}.'**
  String fileReadError(String file);

  /// No description provided for @fileAdded.
  ///
  /// In es, this message translates to:
  /// **'Se agrego {file}.'**
  String fileAdded(String file);

  /// No description provided for @fileImportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar el archivo: {error}'**
  String fileImportError(String error);

  /// No description provided for @textExtractionError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la extracción de texto: {error}'**
  String textExtractionError(String error);

  /// No description provided for @visualPdfWarning.
  ///
  /// In es, this message translates to:
  /// **'Elige un rango de páginas para exportar como imágenes con traducciones vinculadas superpuestas. El resultado no conservará texto seleccionable, enlaces ni la estructura original del PDF; el tamaño físico de las páginas también puede variar. Las traducciones sin región no aparecerán. Revisa el resultado: el fondo automático puede tapar dibujos o dejar visible texto original. No uses esta función para ocultar información confidencial.'**
  String get visualPdfWarning;

  /// No description provided for @preparePdf.
  ///
  /// In es, this message translates to:
  /// **'Preparar PDF'**
  String get preparePdf;

  /// No description provided for @noPagesToExport.
  ///
  /// In es, this message translates to:
  /// **'No hay páginas para exportar.'**
  String get noPagesToExport;

  /// No description provided for @reviewExport.
  ///
  /// In es, this message translates to:
  /// **'Revisa la exportación'**
  String get reviewExport;

  /// No description provided for @visualPdfNoTranslations.
  ///
  /// In es, this message translates to:
  /// **'No se encontró ninguna traducción vinculada. El PDF contendrá únicamente las páginas originales.'**
  String get visualPdfNoTranslations;

  /// No description provided for @visualPdfOverflow.
  ///
  /// In es, this message translates to:
  /// **'{count} región(es) contienen texto que no cabe. Se conservará el original en esas áreas; ajusta las regiones o guarda el PDF así.'**
  String visualPdfOverflow(int count);

  /// No description provided for @saveAnyway.
  ///
  /// In es, this message translates to:
  /// **'Guardar de todos modos'**
  String get saveAnyway;

  /// No description provided for @visualPdfExported.
  ///
  /// In es, this message translates to:
  /// **'PDF visual exportado.'**
  String get visualPdfExported;

  /// No description provided for @visualPdfExportError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo exportar el PDF visual: {error}'**
  String visualPdfExportError(String error);

  /// No description provided for @visualFileTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El archivo no puede superar 128 MB.'**
  String get visualFileTooLarge;

  /// No description provided for @deleteVisualPage.
  ///
  /// In es, this message translates to:
  /// **'Eliminar pagina visual'**
  String get deleteVisualPage;

  /// No description provided for @deleteVisualPageWarning.
  ///
  /// In es, this message translates to:
  /// **'Se eliminara {file} y sus regiones. Los segmentos no se eliminaran.'**
  String deleteVisualPageWarning(String file);

  /// No description provided for @deleteVisualPageError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar la pagina: {error}'**
  String deleteVisualPageError(String error);

  /// No description provided for @contourTooLong.
  ///
  /// In es, this message translates to:
  /// **'El contorno es demasiado largo. Traza una región más pequeña.'**
  String get contourTooLong;

  /// No description provided for @contourNeedsPoints.
  ///
  /// In es, this message translates to:
  /// **'Dibuja un contorno con al menos tres puntos.'**
  String get contourNeedsPoints;

  /// No description provided for @magneticLassoError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo preparar el lazo magnético: {error}'**
  String magneticLassoError(String error);

  /// No description provided for @linkToRegion.
  ///
  /// In es, this message translates to:
  /// **'Vincular a region {number}'**
  String linkToRegion(int number);

  /// No description provided for @linkRegionsHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona uno o varios segmentos. La region puede reutilizarse en distintos segmentos.'**
  String get linkRegionsHint;

  /// No description provided for @linkedSegmentsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} segmentos vinculados'**
  String linkedSegmentsCount(int count);

  /// No description provided for @saveLinks.
  ///
  /// In es, this message translates to:
  /// **'Guardar vinculos'**
  String get saveLinks;

  /// No description provided for @noFreeformContour.
  ///
  /// In es, this message translates to:
  /// **'La región no tiene un contorno de forma libre.'**
  String get noFreeformContour;

  /// No description provided for @contourUpdated.
  ///
  /// In es, this message translates to:
  /// **'Contorno actualizado.'**
  String get contourUpdated;

  /// No description provided for @contourUpdateError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar el contorno: {error}'**
  String contourUpdateError(String error);

  /// No description provided for @addImageHint.
  ///
  /// In es, this message translates to:
  /// **'Agrega una imagen o comic CBZ.'**
  String get addImageHint;

  /// No description provided for @importImage.
  ///
  /// In es, this message translates to:
  /// **'Importar imagen'**
  String get importImage;

  /// No description provided for @viewPage.
  ///
  /// In es, this message translates to:
  /// **'Ver página'**
  String get viewPage;

  /// No description provided for @balloonsAndSegments.
  ///
  /// In es, this message translates to:
  /// **'Globos y segmentos'**
  String get balloonsAndSegments;

  /// No description provided for @invalidImageSize.
  ///
  /// In es, this message translates to:
  /// **'Tamano de imagen no valido.'**
  String get invalidImageSize;

  /// No description provided for @regionsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las regiones: {error}'**
  String regionsLoadError(String error);

  /// No description provided for @ocrEmptyDocumentsOnly.
  ///
  /// In es, this message translates to:
  /// **'El OCR solo se puede ejecutar en documentos sin segmentos.'**
  String get ocrEmptyDocumentsOnly;

  /// No description provided for @ocrNoPages.
  ///
  /// In es, this message translates to:
  /// **'No hay páginas visuales disponibles para el OCR.'**
  String get ocrNoPages;

  /// No description provided for @pdfTextTitle.
  ///
  /// In es, this message translates to:
  /// **'Texto del PDF'**
  String get pdfTextTitle;

  /// No description provided for @pdfTextChoiceHint.
  ///
  /// In es, this message translates to:
  /// **'El PDF contiene texto seleccionable. Puedes usarlo y aplicar OCR a páginas sin texto, o usar OCR en todas las páginas. En páginas mixtas el texto incrustado puede no incluir texto de imágenes.'**
  String get pdfTextChoiceHint;

  /// No description provided for @useOcr.
  ///
  /// In es, this message translates to:
  /// **'Usar OCR'**
  String get useOcr;

  /// No description provided for @usePdfText.
  ///
  /// In es, this message translates to:
  /// **'Usar texto del PDF'**
  String get usePdfText;

  /// No description provided for @ocrUnavailablePlatforms.
  ///
  /// In es, this message translates to:
  /// **'Los archivos se importaron, pero el OCR solo está disponible en Windows, Android y web.'**
  String get ocrUnavailablePlatforms;

  /// No description provided for @extractingPageText.
  ///
  /// In es, this message translates to:
  /// **'Extrayendo texto de las páginas'**
  String get extractingPageText;

  /// No description provided for @ocrUnavailableForPage.
  ///
  /// In es, this message translates to:
  /// **'{file}: el OCR no está disponible en esta plataforma.'**
  String ocrUnavailableForPage(String file);

  /// No description provided for @ocrCheckWindowsLanguage.
  ///
  /// In es, this message translates to:
  /// **'Comprueba que el idioma OCR esté instalado en Windows.'**
  String get ocrCheckWindowsLanguage;

  /// No description provided for @ocrCheckSource.
  ///
  /// In es, this message translates to:
  /// **'Comprueba el idioma de origen y que el texto sea legible.'**
  String get ocrCheckSource;

  /// No description provided for @ocrIncomplete.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar el OCR'**
  String get ocrIncomplete;

  /// No description provided for @noTextDetected.
  ///
  /// In es, this message translates to:
  /// **'No se detectó texto'**
  String get noTextDetected;

  /// No description provided for @ocrPagesFailedDetails.
  ///
  /// In es, this message translates to:
  /// **'No se detectó texto y ocurrió un error en {failed} de {total} página(s). Las páginas importadas se conservan. Consulta los detalles para diagnosticar el problema.\n\n{details}'**
  String ocrPagesFailedDetails(int failed, int total, String details);

  /// No description provided for @savingSegments.
  ///
  /// In es, this message translates to:
  /// **'Guardando segmentos'**
  String get savingSegments;

  /// No description provided for @ocrDocumentHasSegments.
  ///
  /// In es, this message translates to:
  /// **'El documento ya tiene segmentos; no se importó el OCR.'**
  String get ocrDocumentHasSegments;

  /// No description provided for @segmentsCreatedForReview.
  ///
  /// In es, this message translates to:
  /// **'Se crearon {count} segmentos para revisar.'**
  String segmentsCreatedForReview(int count);

  /// No description provided for @characters.
  ///
  /// In es, this message translates to:
  /// **'Personajes'**
  String get characters;

  /// No description provided for @modulePausedHint.
  ///
  /// In es, this message translates to:
  /// **'Este módulo está pausado. Actívalo desde Herramientas del proyecto.'**
  String get modulePausedHint;

  /// No description provided for @paused.
  ///
  /// In es, this message translates to:
  /// **'pausado'**
  String get paused;

  /// No description provided for @activateModuleHint.
  ///
  /// In es, this message translates to:
  /// **'Activa este módulo desde Herramientas del proyecto.'**
  String get activateModuleHint;

  /// No description provided for @newProposal.
  ///
  /// In es, this message translates to:
  /// **'Nueva propuesta'**
  String get newProposal;

  /// No description provided for @saveProposal.
  ///
  /// In es, this message translates to:
  /// **'Guardar propuesta'**
  String get saveProposal;

  /// No description provided for @proposalsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las propuestas: {error}'**
  String proposalsLoadError(String error);

  /// No description provided for @noInlineProposals.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay propuestas.'**
  String get noInlineProposals;

  /// No description provided for @applyProposal.
  ///
  /// In es, this message translates to:
  /// **'Aplicar propuesta'**
  String get applyProposal;

  /// No description provided for @discardProposal.
  ///
  /// In es, this message translates to:
  /// **'Descartar propuesta'**
  String get discardProposal;

  /// No description provided for @saveNote.
  ///
  /// In es, this message translates to:
  /// **'Guardar nota'**
  String get saveNote;

  /// No description provided for @cancelEditing.
  ///
  /// In es, this message translates to:
  /// **'Cancelar edición'**
  String get cancelEditing;

  /// No description provided for @notesLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las notas: {error}'**
  String notesLoadError(String error);

  /// No description provided for @noInlineNotes.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay notas.'**
  String get noInlineNotes;

  /// No description provided for @charactersLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar los personajes: {error}'**
  String charactersLoadError(String error);

  /// No description provided for @linksLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar los vínculos: {error}'**
  String linksLoadError(String error);

  /// No description provided for @noCharactersHint.
  ///
  /// In es, this message translates to:
  /// **'No hay personajes disponibles. Créelos desde Herramientas del proyecto.'**
  String get noCharactersHint;

  /// No description provided for @memoryNotSelected.
  ///
  /// In es, this message translates to:
  /// **'No se seleccionó una memoria; el proyecto quedó vacío.'**
  String get memoryNotSelected;

  /// No description provided for @importingMemory.
  ///
  /// In es, this message translates to:
  /// **'Importando memoria de traducción'**
  String get importingMemory;

  /// No description provided for @createdButMemoryFailed.
  ///
  /// In es, this message translates to:
  /// **'El proyecto se creó, pero no se importó la memoria: {error}'**
  String createdButMemoryFailed(String error);

  /// No description provided for @selectProjectVisualFiles.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar archivos visuales del proyecto'**
  String get selectProjectVisualFiles;

  /// No description provided for @namedFileTooLarge.
  ///
  /// In es, this message translates to:
  /// **'{file} supera el limite de 128 MB.'**
  String namedFileTooLarge(String file);

  /// No description provided for @createdButFilesFailed.
  ///
  /// In es, this message translates to:
  /// **'El proyecto se creo, pero no se completaron todos los archivos: {error}'**
  String createdButFilesFailed(String error);

  /// No description provided for @saveKotobaBackup.
  ///
  /// In es, this message translates to:
  /// **'Guardar respaldo de Kotoba'**
  String get saveKotobaBackup;

  /// No description provided for @selectKotobaBackup.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar respaldo de Kotoba'**
  String get selectKotobaBackup;

  /// No description provided for @selectedFileReadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer el archivo seleccionado.'**
  String get selectedFileReadError;

  /// No description provided for @restoreLibrary.
  ///
  /// In es, this message translates to:
  /// **'Restaurar biblioteca'**
  String get restoreLibrary;

  /// No description provided for @restoreLibraryWarning.
  ///
  /// In es, this message translates to:
  /// **'La restauracion solo funciona cuando la biblioteca esta vacia. No se sobrescribiran proyectos existentes.'**
  String get restoreLibraryWarning;

  /// No description provided for @validateAndRestore.
  ///
  /// In es, this message translates to:
  /// **'Validar y restaurar'**
  String get validateAndRestore;

  /// No description provided for @libraryRestored.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca restaurada correctamente.'**
  String get libraryRestored;

  /// No description provided for @renameProject.
  ///
  /// In es, this message translates to:
  /// **'Renombrar proyecto'**
  String get renameProject;

  /// No description provided for @deleteProjectPermanently.
  ///
  /// In es, this message translates to:
  /// **'Eliminar proyecto definitivamente'**
  String get deleteProjectPermanently;

  /// No description provided for @deleteProjectWarning.
  ///
  /// In es, this message translates to:
  /// **'Se eliminara \"{name}\" y todos sus documentos, segmentos e historial local. Exporta un respaldo desde la biblioteca antes de continuar. La accion no se puede deshacer.'**
  String deleteProjectWarning(String name);

  /// No description provided for @selectedFileAccessError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo acceder al archivo seleccionado.'**
  String get selectedFileAccessError;

  /// No description provided for @logoUpdated.
  ///
  /// In es, this message translates to:
  /// **'Logo actualizado.'**
  String get logoUpdated;

  /// No description provided for @logoRestored.
  ///
  /// In es, this message translates to:
  /// **'Logo predeterminado restaurado.'**
  String get logoRestored;

  /// No description provided for @importTranslationResource.
  ///
  /// In es, this message translates to:
  /// **'Importar recurso de traduccion'**
  String get importTranslationResource;

  /// No description provided for @exportResource.
  ///
  /// In es, this message translates to:
  /// **'Exportar recurso'**
  String get exportResource;

  /// No description provided for @resourceFileTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El archivo no puede superar 16 MB.'**
  String get resourceFileTooLarge;

  /// No description provided for @memoryPickerTbxError.
  ///
  /// In es, this message translates to:
  /// **'TBX contiene términos; usa TMX, XLIFF, CSV o TSV.'**
  String get memoryPickerTbxError;

  /// No description provided for @memoryPickerColumnsError.
  ///
  /// In es, this message translates to:
  /// **'El archivo necesita columnas de origen y traducción.'**
  String get memoryPickerColumnsError;

  /// No description provided for @noValidPairs.
  ///
  /// In es, this message translates to:
  /// **'No hay pares válidos para importar.'**
  String get noValidPairs;

  /// No description provided for @allPairsNeedTexts.
  ///
  /// In es, this message translates to:
  /// **'Todos los pares necesitan texto original y traducción.'**
  String get allPairsNeedTexts;

  /// No description provided for @parallelDocxWarning.
  ///
  /// In es, this message translates to:
  /// **'DOCX: solo se extraen párrafos del cuerpo y tablas; se omiten formato, encabezados, pies, notas, cuadros de texto, imágenes y otros objetos. Revisa el texto y su orden antes de importar.'**
  String get parallelDocxWarning;

  /// No description provided for @parallelPdfWarning.
  ///
  /// In es, this message translates to:
  /// **'PDF: se importan líneas de texto seleccionable en el orden de extracción, que puede diferir del orden de lectura, especialmente en columnas y tablas. El texto en imágenes no se reconoce; revisa todas las páginas y pares.'**
  String get parallelPdfWarning;

  /// No description provided for @parallelPdfMissingText.
  ///
  /// In es, this message translates to:
  /// **'Páginas sin texto seleccionable: {pages}. Pueden contener imágenes con texto que se omitirá.'**
  String parallelPdfMissingText(String pages);

  /// No description provided for @tmxMetadataWarning.
  ///
  /// In es, this message translates to:
  /// **'TMX: se importan texto fuente y traducción; propiedades, contextos y estados de otros CAT no se conservan.'**
  String get tmxMetadataWarning;

  /// No description provided for @tmxInlineWarning.
  ///
  /// In es, this message translates to:
  /// **'TMX: se detectaron etiquetas inline. No se conservan ni se protegen; sus códigos internos pueden aparecer como texto. No uses esta importación si necesitas recuperar el formato o las etiquetas.'**
  String get tmxInlineWarning;

  /// No description provided for @tbxMetadataWarning.
  ///
  /// In es, this message translates to:
  /// **'TBX: solo se importan primer término por idioma y notas; identificadores, contextos y demás propiedades se descartan.'**
  String get tbxMetadataWarning;

  /// No description provided for @xliffMetadataWarning.
  ///
  /// In es, this message translates to:
  /// **'XLIFF: se conservan fuente y traducción; notas, estados, segmentación avanzada y etiquetas inline no se importan. Los códigos internos de las etiquetas pueden aparecer como texto. No uses esta importación si necesitas recuperar el formato o las etiquetas.'**
  String get xliffMetadataWarning;

  /// No description provided for @mergeCount.
  ///
  /// In es, this message translates to:
  /// **'Fusionar {count}'**
  String mergeCount(int count);

  /// No description provided for @importUnevenColumns.
  ///
  /// In es, this message translates to:
  /// **'Hay filas con distinto número de columnas; se completarán durante la vista previa.'**
  String get importUnevenColumns;

  /// No description provided for @importInvalidUtf8.
  ///
  /// In es, this message translates to:
  /// **'Se encontraron caracteres que no pudieron decodificarse como UTF-8.'**
  String get importInvalidUtf8;

  /// No description provided for @importTextAfterQuote.
  ///
  /// In es, this message translates to:
  /// **'Se encontró texto después de cerrar una celda entre comillas.'**
  String get importTextAfterQuote;

  /// No description provided for @importUnclosedQuote.
  ///
  /// In es, this message translates to:
  /// **'Hay una comilla sin cerrar; el resto del archivo se importará como parte de esa celda.'**
  String get importUnclosedQuote;

  /// No description provided for @importRowColumns.
  ///
  /// In es, this message translates to:
  /// **'La fila {row} tiene {columns} columnas; se completará hasta {expected}.'**
  String importRowColumns(int row, int columns, int expected);

  /// No description provided for @importSourceLanguageMismatch.
  ///
  /// In es, this message translates to:
  /// **'El idioma fuente XLIFF ({file}) no coincide con el proyecto ({project}).'**
  String importSourceLanguageMismatch(String file, String project);

  /// No description provided for @importTargetLanguageMismatch.
  ///
  /// In es, this message translates to:
  /// **'El idioma destino XLIFF ({file}) no coincide con el proyecto ({project}).'**
  String importTargetLanguageMismatch(String file, String project);

  /// No description provided for @visualPdfPixelLimit.
  ///
  /// In es, this message translates to:
  /// **'El rango supera el límite de 20 millones de píxeles en total o 12 millones por página. Selecciona un rango más pequeño.'**
  String get visualPdfPixelLimit;

  /// No description provided for @visualPdfMemoryLimit.
  ///
  /// In es, this message translates to:
  /// **'Las páginas renderizadas superan el límite de 96 MB. Selecciona un rango más pequeño.'**
  String get visualPdfMemoryLimit;

  /// No description provided for @preparingVisualPdf.
  ///
  /// In es, this message translates to:
  /// **'Preparando PDF visual'**
  String get preparingVisualPdf;

  /// No description provided for @savingVisualPdf.
  ///
  /// In es, this message translates to:
  /// **'Guardando PDF visual'**
  String get savingVisualPdf;

  /// No description provided for @visualOpenError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir {file}.'**
  String visualOpenError(String file);

  /// No description provided for @visualDimensionsChanged.
  ///
  /// In es, this message translates to:
  /// **'Las dimensiones de {file} cambiaron.'**
  String visualDimensionsChanged(String file);

  /// No description provided for @visualEncodeError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo codificar la página.'**
  String get visualEncodeError;

  /// No description provided for @visualAnalyzeError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo analizar {file}.'**
  String visualAnalyzeError(String file);

  /// No description provided for @xliffProtectedTag.
  ///
  /// In es, this message translates to:
  /// **'El contenido protegido del tag {value} no se puede modificar.'**
  String xliffProtectedTag(String value);

  /// No description provided for @xliffInvalidMarker.
  ///
  /// In es, this message translates to:
  /// **'Marcador de tag inválido.'**
  String get xliffInvalidMarker;

  /// No description provided for @xliffIdentifierTooLong.
  ///
  /// In es, this message translates to:
  /// **'El identificador del tag es demasiado largo.'**
  String get xliffIdentifierTooLong;

  /// No description provided for @xliffUnknownTag.
  ///
  /// In es, this message translates to:
  /// **'Tag desconocido: {value}.'**
  String xliffUnknownTag(String value);

  /// No description provided for @xliffIncorrectClosing.
  ///
  /// In es, this message translates to:
  /// **'Cierre de tag incorrecto: {value}.'**
  String xliffIncorrectClosing(String value);

  /// No description provided for @xliffDuplicateTag.
  ///
  /// In es, this message translates to:
  /// **'Tag duplicado: {value}.'**
  String xliffDuplicateTag(String value);

  /// No description provided for @xliffDuplicatePair.
  ///
  /// In es, this message translates to:
  /// **'Par de tags duplicado: {value}.'**
  String xliffDuplicatePair(String value);

  /// No description provided for @xliffIncorrectPairClosing.
  ///
  /// In es, this message translates to:
  /// **'Cierre de par incorrecto: {value}.'**
  String xliffIncorrectPairClosing(String value);

  /// No description provided for @xliffUnclosedTag.
  ///
  /// In es, this message translates to:
  /// **'Falta cerrar un tag.'**
  String get xliffUnclosedTag;

  /// No description provided for @xliffMissingTags.
  ///
  /// In es, this message translates to:
  /// **'Faltan tags del texto original.'**
  String get xliffMissingTags;

  /// No description provided for @xliffSegmentError.
  ///
  /// In es, this message translates to:
  /// **'Segmento {number}: {message}'**
  String xliffSegmentError(int number, String message);

  /// No description provided for @xliffEncoding.
  ///
  /// In es, this message translates to:
  /// **'El XLIFF debe declarar codificación UTF-8.'**
  String get xliffEncoding;

  /// No description provided for @xliffVersion.
  ///
  /// In es, this message translates to:
  /// **'Solo se admiten XLIFF 1.2 y 2.0 con su namespace oficial.'**
  String get xliffVersion;

  /// No description provided for @xliffFileLanguages.
  ///
  /// In es, this message translates to:
  /// **'Los archivos XLIFF deben tener los mismos idiomas.'**
  String get xliffFileLanguages;

  /// No description provided for @xliffSegmentedSource.
  ///
  /// In es, this message translates to:
  /// **'XLIFF 1.2 segmentado con seg-source aún no es compatible.'**
  String get xliffSegmentedSource;

  /// No description provided for @xliffInvalidSegment.
  ///
  /// In es, this message translates to:
  /// **'Segmento XLIFF con source o target inválido.'**
  String get xliffInvalidSegment;

  /// No description provided for @xliffNoSegments.
  ///
  /// In es, this message translates to:
  /// **'El XLIFF no contiene segmentos.'**
  String get xliffNoSegments;

  /// No description provided for @xliffNonTranslatable.
  ///
  /// In es, this message translates to:
  /// **'El segmento está marcado como no traducible.'**
  String get xliffNonTranslatable;

  /// No description provided for @xliffReservedMarker.
  ///
  /// In es, this message translates to:
  /// **'El texto contiene un marcador reservado de Kotoba.'**
  String get xliffReservedMarker;

  /// No description provided for @xliffUnsupportedInline.
  ///
  /// In es, this message translates to:
  /// **'Código inline XLIFF no compatible: {value}.'**
  String xliffUnsupportedInline(String value);

  /// No description provided for @xliffCanReorder.
  ///
  /// In es, this message translates to:
  /// **'La restricción canReorder aún no es compatible.'**
  String get xliffCanReorder;

  /// No description provided for @xliffMarkerNeedsMtype.
  ///
  /// In es, this message translates to:
  /// **'El tag mrk necesita mtype.'**
  String get xliffMarkerNeedsMtype;

  /// No description provided for @xliffMissingInlineId.
  ///
  /// In es, this message translates to:
  /// **'Código inline sin identificador.'**
  String get xliffMissingInlineId;

  /// No description provided for @xliffMarkerNeedsType.
  ///
  /// In es, this message translates to:
  /// **'El tag mrk necesita {value}.'**
  String xliffMarkerNeedsType(String value);

  /// No description provided for @xliffIsolatedCodes.
  ///
  /// In es, this message translates to:
  /// **'Los códigos aislados aún no son compatibles.'**
  String get xliffIsolatedCodes;

  /// No description provided for @xliffAnonymousMarkers.
  ///
  /// In es, this message translates to:
  /// **'No se admiten varios tags mrk sin identificador en un segmento.'**
  String get xliffAnonymousMarkers;

  /// No description provided for @xliffInlineMustBeEmpty.
  ///
  /// In es, this message translates to:
  /// **'El código inline debe estar vacío.'**
  String get xliffInlineMustBeEmpty;

  /// No description provided for @xliffUnsupportedSubflow.
  ///
  /// In es, this message translates to:
  /// **'Los subflujos inline aún no son compatibles.'**
  String get xliffUnsupportedSubflow;

  /// No description provided for @xliffInvalidItPosition.
  ///
  /// In es, this message translates to:
  /// **'El tag it necesita pos=\"begin\" o pos=\"end\".'**
  String get xliffInvalidItPosition;

  /// No description provided for @xliffMissingPairReference.
  ///
  /// In es, this message translates to:
  /// **'Los tags emparejados requieren una referencia explícita.'**
  String get xliffMissingPairReference;

  /// No description provided for @xliffDuplicateInlineId.
  ///
  /// In es, this message translates to:
  /// **'Identificador inline duplicado: {value}.'**
  String xliffDuplicateInlineId(String value);

  /// No description provided for @xliffUnmatchedTarget.
  ///
  /// In es, this message translates to:
  /// **'Código de destino sin equivalente en origen: {value}.'**
  String xliffUnmatchedTarget(String value);

  /// No description provided for @xliffDuplicateTarget.
  ///
  /// In es, this message translates to:
  /// **'Código de destino duplicado: {value}.'**
  String xliffDuplicateTarget(String value);

  /// No description provided for @xliffUnsupportedInlineNode.
  ///
  /// In es, this message translates to:
  /// **'Nodo inline XLIFF no compatible.'**
  String get xliffUnsupportedInlineNode;

  /// No description provided for @xliffSizeLimit.
  ///
  /// In es, this message translates to:
  /// **'El XLIFF supera 8 MB.'**
  String get xliffSizeLimit;

  /// No description provided for @xliffSegmentLimit.
  ///
  /// In es, this message translates to:
  /// **'El XLIFF supera 5000 segmentos.'**
  String get xliffSegmentLimit;

  /// No description provided for @xliffNoEditableSegments.
  ///
  /// In es, this message translates to:
  /// **'No hay segmentos traducibles con texto.'**
  String get xliffNoEditableSegments;

  /// No description provided for @xliffProjectLanguages.
  ///
  /// In es, this message translates to:
  /// **'Los idiomas srcLang y trgLang del XLIFF deben coincidir con el proyecto.'**
  String get xliffProjectLanguages;

  /// No description provided for @xliffDocumentNotEmpty.
  ///
  /// In es, this message translates to:
  /// **'Importa el XLIFF en un documento vacío.'**
  String get xliffDocumentNotEmpty;

  /// No description provided for @xliffMissingLink.
  ///
  /// In es, this message translates to:
  /// **'Falta el vínculo del segmento con el XLIFF original.'**
  String get xliffMissingLink;

  /// No description provided for @xliffInvalidLink.
  ///
  /// In es, this message translates to:
  /// **'El vínculo del segmento XLIFF no es válido.'**
  String get xliffInvalidLink;

  /// No description provided for @xliffChangedSegment.
  ///
  /// In es, this message translates to:
  /// **'El segmento ya no coincide con su XLIFF original.'**
  String get xliffChangedSegment;

  /// No description provided for @xliffMissingOriginal.
  ///
  /// In es, this message translates to:
  /// **'Este documento no contiene un XLIFF original.'**
  String get xliffMissingOriginal;

  /// No description provided for @xliffSegmentMismatch.
  ///
  /// In es, this message translates to:
  /// **'Los segmentos no corresponden al XLIFF original.'**
  String get xliffSegmentMismatch;

  /// No description provided for @xliffMissingSegments.
  ///
  /// In es, this message translates to:
  /// **'Faltan segmentos del XLIFF; no se puede exportar.'**
  String get xliffMissingSegments;

  /// No description provided for @xliffSubflowWarningTitle.
  ///
  /// In es, this message translates to:
  /// **'Texto dentro de tags XLIFF'**
  String get xliffSubflowWarningTitle;

  /// No description provided for @xliffSubflowWarning.
  ///
  /// In es, this message translates to:
  /// **'Este archivo contiene subflujos dentro de tags. Pueden incluir texto traducible que Kotoba no muestra ni permite editar. Se conservarán sin cambios al exportar. Si necesitas traducir ese texto, cancela y usa una herramienta compatible.'**
  String get xliffSubflowWarning;

  /// No description provided for @backupMissingVisual.
  ///
  /// In es, this message translates to:
  /// **'Falta un archivo visual; no se puede respaldar sin perder datos: {value}'**
  String backupMissingVisual(String value);

  /// No description provided for @backupCorruptVisual.
  ///
  /// In es, this message translates to:
  /// **'Un archivo visual no coincide con su huella; respaldo cancelado: {value}'**
  String backupCorruptVisual(String value);

  /// No description provided for @backupSizeLimit.
  ///
  /// In es, this message translates to:
  /// **'El respaldo supera el límite de 512 MB.'**
  String get backupSizeLimit;

  /// No description provided for @backupInvalidSize.
  ///
  /// In es, this message translates to:
  /// **'El respaldo debe pesar como máximo 512 MB y no estar vacío.'**
  String get backupInvalidSize;

  /// No description provided for @backupInvalidPaths.
  ///
  /// In es, this message translates to:
  /// **'El respaldo contiene rutas inválidas.'**
  String get backupInvalidPaths;

  /// No description provided for @backupMissingManifest.
  ///
  /// In es, this message translates to:
  /// **'El archivo no contiene un manifiesto.'**
  String get backupMissingManifest;

  /// No description provided for @backupIncompatible.
  ///
  /// In es, this message translates to:
  /// **'El respaldo no es compatible con esta versión de Kotoba.'**
  String get backupIncompatible;

  /// No description provided for @backupIncomplete.
  ///
  /// In es, this message translates to:
  /// **'El respaldo está incompleto.'**
  String get backupIncomplete;

  /// No description provided for @backupUnknownTable.
  ///
  /// In es, this message translates to:
  /// **'El respaldo contiene una tabla desconocida.'**
  String get backupUnknownTable;

  /// No description provided for @backupForbiddenFile.
  ///
  /// In es, this message translates to:
  /// **'El respaldo contiene un archivo no permitido.'**
  String get backupForbiddenFile;

  /// No description provided for @backupIntegrity.
  ///
  /// In es, this message translates to:
  /// **'No coincide la integridad de \"{value}\".'**
  String backupIntegrity(String value);

  /// No description provided for @backupInvalidMediaTable.
  ///
  /// In es, this message translates to:
  /// **'La tabla de archivos visuales es inválida.'**
  String get backupInvalidMediaTable;

  /// No description provided for @backupInvalidMediaReference.
  ///
  /// In es, this message translates to:
  /// **'Referencia multimedia inválida.'**
  String get backupInvalidMediaReference;

  /// No description provided for @backupDuplicateMedia.
  ///
  /// In es, this message translates to:
  /// **'Nombre multimedia duplicado.'**
  String get backupDuplicateMedia;

  /// No description provided for @backupMissingMedia.
  ///
  /// In es, this message translates to:
  /// **'Faltan archivos visuales en el respaldo.'**
  String get backupMissingMedia;

  /// No description provided for @backupInvalidMediaHash.
  ///
  /// In es, this message translates to:
  /// **'No coincide la huella del archivo {value}.'**
  String backupInvalidMediaHash(String value);

  /// No description provided for @backupLibraryNotEmpty.
  ///
  /// In es, this message translates to:
  /// **'La restauración solo se permite en una biblioteca vacía; exporta un respaldo y no se sobrescribirán datos.'**
  String get backupLibraryNotEmpty;

  /// No description provided for @backupMissingTable.
  ///
  /// In es, this message translates to:
  /// **'Falta la tabla \"{value}\" en el respaldo.'**
  String backupMissingTable(String value);

  /// No description provided for @backupInvalidMediaName.
  ///
  /// In es, this message translates to:
  /// **'Nombre de archivo multimedia inválido.'**
  String get backupInvalidMediaName;

  /// No description provided for @backupExistingFile.
  ///
  /// In es, this message translates to:
  /// **'El archivo ya existe; no se sobrescribió: {value}'**
  String backupExistingFile(String value);

  /// No description provided for @backupLibraryChanged.
  ///
  /// In es, this message translates to:
  /// **'La biblioteca dejó de estar vacía; no se modificaron sus datos.'**
  String get backupLibraryChanged;

  /// No description provided for @backupInvalidTable.
  ///
  /// In es, this message translates to:
  /// **'Datos inválidos en \"{value}\".'**
  String backupInvalidTable(String value);

  /// No description provided for @backupInvalidRow.
  ///
  /// In es, this message translates to:
  /// **'Fila inválida en \"{value}\".'**
  String backupInvalidRow(String value);

  /// No description provided for @segmentFileRows.
  ///
  /// In es, this message translates to:
  /// **'El archivo supera el máximo de {value} filas.'**
  String segmentFileRows(String value);

  /// No description provided for @segmentFileColumns.
  ///
  /// In es, this message translates to:
  /// **'El archivo supera el máximo de {value} columnas.'**
  String segmentFileColumns(String value);

  /// No description provided for @segmentFileUnits.
  ///
  /// In es, this message translates to:
  /// **'El archivo supera el máximo de {value} unidades.'**
  String segmentFileUnits(String value);

  /// No description provided for @segmentUnsupportedSpreadsheet.
  ///
  /// In es, this message translates to:
  /// **'Formato de hoja de cálculo no admitido: .{value}'**
  String segmentUnsupportedSpreadsheet(String value);

  /// No description provided for @segmentNoSheets.
  ///
  /// In es, this message translates to:
  /// **'El libro no contiene hojas de cálculo.'**
  String get segmentNoSheets;

  /// No description provided for @segmentMissingSheet.
  ///
  /// In es, this message translates to:
  /// **'No se encontró la hoja \"{value}\".'**
  String segmentMissingSheet(String value);

  /// No description provided for @segmentSheetRows.
  ///
  /// In es, this message translates to:
  /// **'La hoja supera el máximo de {value} filas.'**
  String segmentSheetRows(String value);

  /// No description provided for @segmentSheetColumns.
  ///
  /// In es, this message translates to:
  /// **'La hoja supera el máximo de {value} columnas.'**
  String segmentSheetColumns(String value);

  /// No description provided for @visualExtractingImages.
  ///
  /// In es, this message translates to:
  /// **'Extrayendo imágenes'**
  String get visualExtractingImages;

  /// No description provided for @visualExtractingPages.
  ///
  /// In es, this message translates to:
  /// **'Extrayendo páginas'**
  String get visualExtractingPages;

  /// No description provided for @visualValidatingPages.
  ///
  /// In es, this message translates to:
  /// **'Validando páginas'**
  String get visualValidatingPages;

  /// No description provided for @visualSavingPages.
  ///
  /// In es, this message translates to:
  /// **'Guardando páginas'**
  String get visualSavingPages;

  /// No description provided for @visualExtractingPdf.
  ///
  /// In es, this message translates to:
  /// **'Extrayendo PDF por páginas'**
  String get visualExtractingPdf;

  /// No description provided for @importingTranslationMemory.
  ///
  /// In es, this message translates to:
  /// **'Importando memoria de traducción'**
  String get importingTranslationMemory;

  /// No description provided for @creatingSegmentsProgress.
  ///
  /// In es, this message translates to:
  /// **'Creando segmentos'**
  String get creatingSegmentsProgress;

  /// No description provided for @visualInputSize.
  ///
  /// In es, this message translates to:
  /// **'El archivo debe pesar entre 1 byte y 128 MB.'**
  String get visualInputSize;

  /// No description provided for @visualUnsupportedFile.
  ///
  /// In es, this message translates to:
  /// **'Usa imágenes PNG/JPG, ZIP/CBZ, PDF o DOCX.'**
  String get visualUnsupportedFile;

  /// No description provided for @visualImportNoPages.
  ///
  /// In es, this message translates to:
  /// **'El archivo no contiene páginas o imágenes PNG/JPG compatibles.'**
  String get visualImportNoPages;

  /// No description provided for @visualPageCountLimit.
  ///
  /// In es, this message translates to:
  /// **'El paquete supera el máximo de 1000 páginas.'**
  String get visualPageCountLimit;

  /// No description provided for @visualPageSizeLimit.
  ///
  /// In es, this message translates to:
  /// **'La página {value} está vacía o supera el límite de 50 MB.'**
  String visualPageSizeLimit(String value);

  /// No description provided for @visualTotalPagesLimit.
  ///
  /// In es, this message translates to:
  /// **'Las páginas descomprimidas superan el límite de 512 MB.'**
  String get visualTotalPagesLimit;

  /// No description provided for @visualDuplicatePages.
  ///
  /// In es, this message translates to:
  /// **'Todas las páginas de este archivo ya están en el proyecto.'**
  String get visualDuplicatePages;

  /// No description provided for @visualTexSizeLimit.
  ///
  /// In es, this message translates to:
  /// **'El archivo TEX supera el límite de 128 MB.'**
  String get visualTexSizeLimit;

  /// No description provided for @visualTexNoReferences.
  ///
  /// In es, this message translates to:
  /// **'El archivo TEX no contiene comandos includegraphics.'**
  String get visualTexNoReferences;

  /// No description provided for @visualTexReferenceCount.
  ///
  /// In es, this message translates to:
  /// **'El archivo TEX referencia más de 1000 imágenes.'**
  String get visualTexReferenceCount;

  /// No description provided for @visualTexUnsafeReference.
  ///
  /// In es, this message translates to:
  /// **'Referencia de imagen TEX no segura: {value}'**
  String visualTexUnsafeReference(String value);

  /// No description provided for @visualTexMissingImage.
  ///
  /// In es, this message translates to:
  /// **'No se encontró la imagen TEX: {value}'**
  String visualTexMissingImage(String value);

  /// No description provided for @visualTexOutsideFolder.
  ///
  /// In es, this message translates to:
  /// **'La imagen TEX sale de su carpeta: {value}'**
  String visualTexOutsideFolder(String value);

  /// No description provided for @visualTexImageSize.
  ///
  /// In es, this message translates to:
  /// **'La imagen TEX {value} está vacía o supera el límite de 50 MB.'**
  String visualTexImageSize(String value);

  /// No description provided for @visualTexTotalSize.
  ///
  /// In es, this message translates to:
  /// **'Las imágenes referenciadas superan el límite de 512 MB.'**
  String get visualTexTotalSize;

  /// No description provided for @visualTexPackageSize.
  ///
  /// In es, this message translates to:
  /// **'El paquete de imágenes TEX supera el límite de 128 MB.'**
  String get visualTexPackageSize;

  /// No description provided for @visualRegionOutsidePage.
  ///
  /// In es, this message translates to:
  /// **'La región debe estar dentro de la página.'**
  String get visualRegionOutsidePage;

  /// No description provided for @visualRegionTooSmall.
  ///
  /// In es, this message translates to:
  /// **'La región es demasiado pequeña o sale de la página.'**
  String get visualRegionTooSmall;

  /// No description provided for @visualInvalidContour.
  ///
  /// In es, this message translates to:
  /// **'El contorno de la región no es válido.'**
  String get visualInvalidContour;

  /// No description provided for @visualContourArea.
  ///
  /// In es, this message translates to:
  /// **'El contorno debe encerrar una superficie.'**
  String get visualContourArea;

  /// No description provided for @visualContourOutsidePage.
  ///
  /// In es, this message translates to:
  /// **'El contorno debe estar dentro de la página.'**
  String get visualContourOutsidePage;

  /// No description provided for @visualNoContour.
  ///
  /// In es, this message translates to:
  /// **'La región no tiene un contorno de forma libre.'**
  String get visualNoContour;

  /// No description provided for @visualInvalidRegionLink.
  ///
  /// In es, this message translates to:
  /// **'Vincula la región solo con segmentos activos del mismo documento.'**
  String get visualInvalidRegionLink;

  /// No description provided for @visualPdfNoPages.
  ///
  /// In es, this message translates to:
  /// **'El PDF no contiene páginas.'**
  String get visualPdfNoPages;

  /// No description provided for @visualPdfPageCount.
  ///
  /// In es, this message translates to:
  /// **'El PDF supera el máximo de 1000 páginas.'**
  String get visualPdfPageCount;

  /// No description provided for @visualPdfInvalidDimensions.
  ///
  /// In es, this message translates to:
  /// **'Dimensiones inválidas en la página {value}.'**
  String visualPdfInvalidDimensions(String value);

  /// No description provided for @visualPdfRenderError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo renderizar la página {value}.'**
  String visualPdfRenderError(String value);

  /// No description provided for @visualArchiveFileCount.
  ///
  /// In es, this message translates to:
  /// **'El paquete contiene demasiados archivos.'**
  String get visualArchiveFileCount;

  /// No description provided for @visualArchiveUnsafePath.
  ///
  /// In es, this message translates to:
  /// **'El paquete contiene una ruta no segura: {value}'**
  String visualArchiveUnsafePath(String value);

  /// No description provided for @visualArchivePageSize.
  ///
  /// In es, this message translates to:
  /// **'La página {value} tiene un tamaño no válido.'**
  String visualArchivePageSize(String value);

  /// No description provided for @visualArchiveTotalSize.
  ///
  /// In es, this message translates to:
  /// **'El contenido descomprimido supera el límite de 512 MB.'**
  String get visualArchiveTotalSize;

  /// No description provided for @visualArchiveExtract.
  ///
  /// In es, this message translates to:
  /// **'No se pudo extraer {value}.'**
  String visualArchiveExtract(String value);

  /// No description provided for @visualInvalidImage.
  ///
  /// In es, this message translates to:
  /// **'{value} no es una imagen PNG/JPG válida.'**
  String visualInvalidImage(String value);

  /// No description provided for @visualImagePixelLimit.
  ///
  /// In es, this message translates to:
  /// **'{value} supera el límite de píxeles.'**
  String visualImagePixelLimit(String value);

  /// No description provided for @visualImageDecode.
  ///
  /// In es, this message translates to:
  /// **'{value} no se pudo decodificar.'**
  String visualImageDecode(String value);

  /// No description provided for @visualImageFormat.
  ///
  /// In es, this message translates to:
  /// **'{value} no usa el formato PNG o JPG admitido.'**
  String visualImageFormat(String value);

  /// No description provided for @parallelTextSize.
  ///
  /// In es, this message translates to:
  /// **'Cada archivo debe pesar como máximo 2 MB.'**
  String get parallelTextSize;

  /// No description provided for @parallelInvalidUtf8.
  ///
  /// In es, this message translates to:
  /// **'El archivo no parece ser texto UTF-8.'**
  String get parallelInvalidUtf8;

  /// No description provided for @parallelNoLines.
  ///
  /// In es, this message translates to:
  /// **'El archivo no contiene líneas.'**
  String get parallelNoLines;

  /// No description provided for @parallelLineLimit.
  ///
  /// In es, this message translates to:
  /// **'Cada archivo admite hasta 5000 líneas no vacías.'**
  String get parallelLineLimit;

  /// No description provided for @parallelUnsupportedFile.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un archivo TXT o DOCX.'**
  String get parallelUnsupportedFile;

  /// No description provided for @parallelDocxSize.
  ///
  /// In es, this message translates to:
  /// **'El archivo DOCX supera 16 MB.'**
  String get parallelDocxSize;

  /// No description provided for @parallelDocxFiles.
  ///
  /// In es, this message translates to:
  /// **'El DOCX contiene demasiados archivos.'**
  String get parallelDocxFiles;

  /// No description provided for @parallelDocxLinks.
  ///
  /// In es, this message translates to:
  /// **'El DOCX contiene enlaces no admitidos.'**
  String get parallelDocxLinks;

  /// No description provided for @parallelDocxXmlSize.
  ///
  /// In es, this message translates to:
  /// **'El texto descomprimido del DOCX supera 8 MB o está vacío.'**
  String get parallelDocxXmlSize;

  /// No description provided for @parallelDocxMainCount.
  ///
  /// In es, this message translates to:
  /// **'El DOCX no contiene un documento principal único.'**
  String get parallelDocxMainCount;

  /// No description provided for @parallelDocxMainInvalid.
  ///
  /// In es, this message translates to:
  /// **'El DOCX no contiene un documento principal válido.'**
  String get parallelDocxMainInvalid;

  /// No description provided for @parallelDocxRead.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer el documento principal del DOCX.'**
  String get parallelDocxRead;

  /// No description provided for @parallelDocxDoctype.
  ///
  /// In es, this message translates to:
  /// **'El DOCX contiene una declaración XML no admitida.'**
  String get parallelDocxDoctype;

  /// No description provided for @parallelDocxInvalid.
  ///
  /// In es, this message translates to:
  /// **'El documento principal del DOCX no es válido.'**
  String get parallelDocxInvalid;

  /// No description provided for @parallelDocxBody.
  ///
  /// In es, this message translates to:
  /// **'El DOCX no contiene un cuerpo válido.'**
  String get parallelDocxBody;

  /// No description provided for @parallelDocxTrackedChanges.
  ///
  /// In es, this message translates to:
  /// **'El DOCX contiene cambios controlados; acéptalos o recházalos en Word antes de importarlo.'**
  String get parallelDocxTrackedChanges;

  /// No description provided for @parallelDocxParagraphLimit.
  ///
  /// In es, this message translates to:
  /// **'Cada archivo admite hasta 5000 párrafos no vacíos.'**
  String get parallelDocxParagraphLimit;

  /// No description provided for @parallelDocxNoParagraphs.
  ///
  /// In es, this message translates to:
  /// **'El DOCX no contiene párrafos de texto legible.'**
  String get parallelDocxNoParagraphs;

  /// No description provided for @parallelPdfSize.
  ///
  /// In es, this message translates to:
  /// **'El PDF supera 16 MB.'**
  String get parallelPdfSize;

  /// No description provided for @parallelPdfPages.
  ///
  /// In es, this message translates to:
  /// **'El PDF supera 500 páginas.'**
  String get parallelPdfPages;

  /// No description provided for @parallelPdfReadPage.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer la página {value} del PDF.'**
  String parallelPdfReadPage(int value);

  /// No description provided for @parallelPdfTextSize.
  ///
  /// In es, this message translates to:
  /// **'El texto extraído del PDF supera el límite de 2 millones de caracteres.'**
  String get parallelPdfTextSize;

  /// No description provided for @parallelPdfInvalidCharacters.
  ///
  /// In es, this message translates to:
  /// **'El texto de la página {value} contiene caracteres inválidos; revísalo o usa OCR antes de importar.'**
  String parallelPdfInvalidCharacters(int value);

  /// No description provided for @parallelPdfLineLimit.
  ///
  /// In es, this message translates to:
  /// **'El PDF supera 5000 líneas de texto.'**
  String get parallelPdfLineLimit;

  /// No description provided for @parallelPdfNoText.
  ///
  /// In es, this message translates to:
  /// **'El PDF no contiene texto seleccionable. Usa OCR y revisa el resultado antes de importarlo.'**
  String get parallelPdfNoText;

  /// No description provided for @visualLassoPixelLimit.
  ///
  /// In es, this message translates to:
  /// **'El lazo admite imágenes de hasta 12 millones de píxeles.'**
  String get visualLassoPixelLimit;

  /// No description provided for @visualLassoFileLimit.
  ///
  /// In es, this message translates to:
  /// **'La imagen supera el límite de 50 MB.'**
  String get visualLassoFileLimit;

  /// No description provided for @visualLassoDecode.
  ///
  /// In es, this message translates to:
  /// **'No se pudo analizar la imagen.'**
  String get visualLassoDecode;

  /// No description provided for @visualLassoDimensions.
  ///
  /// In es, this message translates to:
  /// **'Las dimensiones de la imagen no coinciden con la página.'**
  String get visualLassoDimensions;

  /// No description provided for @visualPdfTextGeometry.
  ///
  /// In es, this message translates to:
  /// **'Las coordenadas del texto PDF son inválidas.'**
  String get visualPdfTextGeometry;

  /// No description provided for @visualPdfTextInvalid.
  ///
  /// In es, this message translates to:
  /// **'Texto PDF inválido.'**
  String get visualPdfTextInvalid;

  /// No description provided for @visualPdfTextLine.
  ///
  /// In es, this message translates to:
  /// **'Línea de texto PDF inválida.'**
  String get visualPdfTextLine;

  /// No description provided for @visualPdfTextCoordinates.
  ///
  /// In es, this message translates to:
  /// **'Coordenadas de texto PDF inválidas.'**
  String get visualPdfTextCoordinates;

  /// No description provided for @segmentTaggedAdd.
  ///
  /// In es, this message translates to:
  /// **'No se pueden agregar segmentos a un XLIFF protegido.'**
  String get segmentTaggedAdd;

  /// No description provided for @segmentCollectionCreation.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la colección de personajes.'**
  String get segmentCollectionCreation;

  /// No description provided for @segmentMissingVisualPage.
  ///
  /// In es, this message translates to:
  /// **'No se encontró una página visual para las coordenadas del segmento {value}.'**
  String segmentMissingVisualPage(int value);

  /// No description provided for @segmentImportLimit.
  ///
  /// In es, this message translates to:
  /// **'Importa un máximo de 25000 segmentos por operación.'**
  String get segmentImportLimit;

  /// No description provided for @segmentNoSourceRows.
  ///
  /// In es, this message translates to:
  /// **'Agrega al menos una fila con texto original.'**
  String get segmentNoSourceRows;

  /// No description provided for @segmentOcrCoordinates.
  ///
  /// In es, this message translates to:
  /// **'Las coordenadas OCR deben tener valores positivos.'**
  String get segmentOcrCoordinates;

  /// No description provided for @segmentOcrOutsidePage.
  ///
  /// In es, this message translates to:
  /// **'Las coordenadas OCR exceden los límites de la página visual.'**
  String get segmentOcrOutsidePage;

  /// No description provided for @segmentSplitParts.
  ///
  /// In es, this message translates to:
  /// **'La división necesita al menos dos partes.'**
  String get segmentSplitParts;

  /// No description provided for @segmentMergeCount.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos dos segmentos.'**
  String get segmentMergeCount;

  /// No description provided for @segmentUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Uno de los segmentos ya no está disponible.'**
  String get segmentUnavailable;

  /// No description provided for @segmentDifferentDocuments.
  ///
  /// In es, this message translates to:
  /// **'Selecciona segmentos del mismo documento.'**
  String get segmentDifferentDocuments;

  /// No description provided for @segmentMissing.
  ///
  /// In es, this message translates to:
  /// **'El segmento ya no existe.'**
  String get segmentMissing;

  /// No description provided for @segmentNothingToUndo.
  ///
  /// In es, this message translates to:
  /// **'No hay una importación o edición que se pueda revertir.'**
  String get segmentNothingToUndo;

  /// No description provided for @segmentUndoChanged.
  ///
  /// In es, this message translates to:
  /// **'No se puede revertir: uno de los segmentos ya tiene cambios. El historial se conserva para evitar perder trabajo.'**
  String get segmentUndoChanged;

  /// No description provided for @segmentEmptyTranslation.
  ///
  /// In es, this message translates to:
  /// **'No se puede confirmar una traducción vacía.'**
  String get segmentEmptyTranslation;

  /// No description provided for @segmentTaggedOperation.
  ///
  /// In es, this message translates to:
  /// **'Esta operación no está disponible en documentos XLIFF protegidos.'**
  String get segmentTaggedOperation;

  /// No description provided for @segmentConfirmFirst.
  ///
  /// In es, this message translates to:
  /// **'Primero debes confirmar esta traducción.'**
  String get segmentConfirmFirst;

  /// No description provided for @segmentInvalidMetadata.
  ///
  /// In es, this message translates to:
  /// **'Los metadatos de un segmento no son un objeto JSON.'**
  String get segmentInvalidMetadata;

  /// No description provided for @editorialUnknownModule.
  ///
  /// In es, this message translates to:
  /// **'Módulo desconocido: {value}'**
  String editorialUnknownModule(String value);

  /// No description provided for @editorialEmptyNote.
  ///
  /// In es, this message translates to:
  /// **'La nota no puede estar vacía.'**
  String get editorialEmptyNote;

  /// No description provided for @editorialNoteContext.
  ///
  /// In es, this message translates to:
  /// **'La nota ya no existe en este contexto.'**
  String get editorialNoteContext;

  /// No description provided for @editorialUnknownNoteType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de nota desconocido: {value}'**
  String editorialUnknownNoteType(String value);

  /// No description provided for @editorialNoteTargetMissing.
  ///
  /// In es, this message translates to:
  /// **'El elemento de esta nota ya no existe.'**
  String get editorialNoteTargetMissing;

  /// No description provided for @editorialSegmentMissing.
  ///
  /// In es, this message translates to:
  /// **'El segmento ya no existe o está ignorado.'**
  String get editorialSegmentMissing;

  /// No description provided for @editorialCharacterNotLinked.
  ///
  /// In es, this message translates to:
  /// **'Vincula solo personajes de colecciones del proyecto.'**
  String get editorialCharacterNotLinked;

  /// No description provided for @editorialEmptyProposal.
  ///
  /// In es, this message translates to:
  /// **'Escribe una propuesta.'**
  String get editorialEmptyProposal;

  /// No description provided for @editorialEmptyCollection.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre de colección.'**
  String get editorialEmptyCollection;

  /// No description provided for @editorialCollectionLanguages.
  ///
  /// In es, this message translates to:
  /// **'Los idiomas de la colección no coinciden con el proyecto.'**
  String get editorialCollectionLanguages;

  /// No description provided for @editorialEmptyName.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre.'**
  String get editorialEmptyName;

  /// No description provided for @editorialEmptyAlias.
  ///
  /// In es, this message translates to:
  /// **'Escribe el alias.'**
  String get editorialEmptyAlias;

  /// No description provided for @editorialSameCharacter.
  ///
  /// In es, this message translates to:
  /// **'Una relación necesita dos personajes distintos.'**
  String get editorialSameCharacter;

  /// No description provided for @editorialInvalidRelation.
  ///
  /// In es, this message translates to:
  /// **'Selecciona dos personajes y un tipo de relación.'**
  String get editorialInvalidRelation;

  /// No description provided for @resourceMemoryLanguages.
  ///
  /// In es, this message translates to:
  /// **'Los idiomas de la memoria no coinciden con el proyecto.'**
  String get resourceMemoryLanguages;

  /// No description provided for @resourceMemoryLimit.
  ///
  /// In es, this message translates to:
  /// **'Importa un máximo de 5000 equivalencias a la vez.'**
  String get resourceMemoryLimit;

  /// No description provided for @resourceNoPairs.
  ///
  /// In es, this message translates to:
  /// **'No hay pares de origen y traducción válidos.'**
  String get resourceNoPairs;

  /// No description provided for @resourceMissingTerm.
  ///
  /// In es, this message translates to:
  /// **'Completa el término original y su equivalente.'**
  String get resourceMissingTerm;

  /// No description provided for @resourceNoTerms.
  ///
  /// In es, this message translates to:
  /// **'No hay términos originales con equivalente.'**
  String get resourceNoTerms;

  /// No description provided for @resourceTermLimit.
  ///
  /// In es, this message translates to:
  /// **'Importa un máximo de 5000 términos a la vez.'**
  String get resourceTermLimit;

  /// No description provided for @resourceGlossaryLanguages.
  ///
  /// In es, this message translates to:
  /// **'Los idiomas del glosario no coinciden con el proyecto.'**
  String get resourceGlossaryLanguages;

  /// No description provided for @resourceNoBilingualUnits.
  ///
  /// In es, this message translates to:
  /// **'El archivo {format} no tiene unidades bilingües utilizables.'**
  String resourceNoBilingualUnits(String format);

  /// No description provided for @visualCleanupError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo registrar el archivo ({original}) y falló la limpieza local ({cleanup}). Contacta soporte antes de volver a importar.'**
  String visualCleanupError(String original, String cleanup);

  /// No description provided for @visualStoredContour.
  ///
  /// In es, this message translates to:
  /// **'Contorno visual inválido.'**
  String get visualStoredContour;

  /// No description provided for @visualStoredContourPoint.
  ///
  /// In es, this message translates to:
  /// **'Punto de contorno visual inválido.'**
  String get visualStoredContourPoint;

  /// No description provided for @projectNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre para el proyecto.'**
  String get projectNameRequired;

  /// No description provided for @projectLanguagesRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe los idiomas de origen y destino.'**
  String get projectLanguagesRequired;

  /// No description provided for @projectLanguagesMustDiffer.
  ///
  /// In es, this message translates to:
  /// **'Los idiomas de origen y destino deben diferir.'**
  String get projectLanguagesMustDiffer;

  /// No description provided for @projectEmptyName.
  ///
  /// In es, this message translates to:
  /// **'El nombre no puede estar vacío.'**
  String get projectEmptyName;

  /// No description provided for @documentTitleRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe un título.'**
  String get documentTitleRequired;

  /// No description provided for @projectMemoryPairs.
  ///
  /// In es, this message translates to:
  /// **'Todos los pares necesitan texto original y traducción.'**
  String get projectMemoryPairs;

  /// No description provided for @preparingImport.
  ///
  /// In es, this message translates to:
  /// **'Preparando importación'**
  String get preparingImport;

  /// No description provided for @preparingOperation.
  ///
  /// In es, this message translates to:
  /// **'Preparando operación'**
  String get preparingOperation;

  /// No description provided for @progressOf.
  ///
  /// In es, this message translates to:
  /// **'{current} de {total}'**
  String progressOf(int current, int total);

  /// No description provided for @defaultDocumentTitle.
  ///
  /// In es, this message translates to:
  /// **'Documento 1'**
  String get defaultDocumentTitle;

  /// No description provided for @languageJapanese.
  ///
  /// In es, this message translates to:
  /// **'Japonés'**
  String get languageJapanese;

  /// No description provided for @languageChinese.
  ///
  /// In es, this message translates to:
  /// **'Chino'**
  String get languageChinese;

  /// No description provided for @languageKorean.
  ///
  /// In es, this message translates to:
  /// **'Coreano'**
  String get languageKorean;

  /// No description provided for @spellMissingPlugin.
  ///
  /// In es, this message translates to:
  /// **'El corrector de Windows no está disponible en esta compilación.'**
  String get spellMissingPlugin;

  /// No description provided for @spellEmptyResponse.
  ///
  /// In es, this message translates to:
  /// **'Respuesta vacía del corrector de Windows.'**
  String get spellEmptyResponse;

  /// No description provided for @spellInvalidResponse.
  ///
  /// In es, this message translates to:
  /// **'Respuesta inválida del corrector de Windows.'**
  String get spellInvalidResponse;

  /// No description provided for @spellInvalidRange.
  ///
  /// In es, this message translates to:
  /// **'El corrector devolvió un rango inválido.'**
  String get spellInvalidRange;

  /// No description provided for @spellInvalidRequest.
  ///
  /// In es, this message translates to:
  /// **'Solicitud de corrector inválida.'**
  String get spellInvalidRequest;

  /// No description provided for @spellMissingInput.
  ///
  /// In es, this message translates to:
  /// **'Faltan idioma o texto.'**
  String get spellMissingInput;

  /// No description provided for @spellInvalidInput.
  ///
  /// In es, this message translates to:
  /// **'Idioma o texto de corrector inválido.'**
  String get spellInvalidInput;

  /// No description provided for @spellTextLimit.
  ///
  /// In es, this message translates to:
  /// **'El texto no es válido o supera 16384 caracteres.'**
  String get spellTextLimit;

  /// No description provided for @spellFactoryFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar el corrector de Windows.'**
  String get spellFactoryFailed;

  /// No description provided for @spellDictionaryQuery.
  ///
  /// In es, this message translates to:
  /// **'No se pudo consultar el diccionario de Windows.'**
  String get spellDictionaryQuery;

  /// No description provided for @spellDictionaryOpen.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el diccionario de Windows.'**
  String get spellDictionaryOpen;

  /// No description provided for @spellUnsupported.
  ///
  /// In es, this message translates to:
  /// **'No hay diccionario de Windows para el idioma de destino. Instálalo en la configuración de idioma de Windows.'**
  String get spellUnsupported;

  /// No description provided for @spellCheckFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo revisar la ortografía en Windows.'**
  String get spellCheckFailed;

  /// No description provided for @spellReadErrors.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron leer los errores de ortografía.'**
  String get spellReadErrors;

  /// No description provided for @spellTooManyErrors.
  ///
  /// In es, this message translates to:
  /// **'El segmento tiene demasiados errores para revisarlo de una vez.'**
  String get spellTooManyErrors;

  /// No description provided for @spellSuggestFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron obtener sugerencias.'**
  String get spellSuggestFailed;

  /// No description provided for @spellReadSuggestions.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron leer las sugerencias.'**
  String get spellReadSuggestions;

  /// No description provided for @spellReadReplacement.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer la corrección sugerida.'**
  String get spellReadReplacement;

  /// No description provided for @exportNoContent.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos la fuente o la traducción.'**
  String get exportNoContent;

  /// No description provided for @exportMissingLanguages.
  ///
  /// In es, this message translates to:
  /// **'XLIFF requiere los idiomas del proyecto.'**
  String get exportMissingLanguages;

  /// No description provided for @exportMissingTemplate.
  ///
  /// In es, this message translates to:
  /// **'No hay una estructura de importación guardada.'**
  String get exportMissingTemplate;

  /// No description provided for @exportTemplateInvalid.
  ///
  /// In es, this message translates to:
  /// **'La plantilla de importación no es válida.'**
  String get exportTemplateInvalid;

  /// No description provided for @exportTemplateIncomplete.
  ///
  /// In es, this message translates to:
  /// **'La plantilla de importación está incompleta.'**
  String get exportTemplateIncomplete;

  /// No description provided for @logoUnsupportedFormat.
  ///
  /// In es, this message translates to:
  /// **'El logo debe ser PNG, JPG o WebP.'**
  String get logoUnsupportedFormat;

  /// No description provided for @logoMissingOrLarge.
  ///
  /// In es, this message translates to:
  /// **'La imagen no existe o supera 20 MB.'**
  String get logoMissingOrLarge;

  /// No description provided for @logoInvalidPreference.
  ///
  /// In es, this message translates to:
  /// **'La preferencia del logo no es válida.'**
  String get logoInvalidPreference;

  /// No description provided for @localeNotInitialized.
  ///
  /// In es, this message translates to:
  /// **'Las preferencias no están inicializadas.'**
  String get localeNotInitialized;

  /// No description provided for @localeWriteFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo escribir la preferencia.'**
  String get localeWriteFailed;

  /// No description provided for @visualOcrUnsupported.
  ///
  /// In es, this message translates to:
  /// **'El reconocimiento OCR está disponible en Windows, Android y web.'**
  String get visualOcrUnsupported;

  /// No description provided for @visualOcrLanguageUnsupported.
  ///
  /// In es, this message translates to:
  /// **'El OCR web no admite el idioma de origen: {language}.'**
  String visualOcrLanguageUnsupported(String language);

  /// No description provided for @operationImport.
  ///
  /// In es, this message translates to:
  /// **'importación'**
  String get operationImport;

  /// No description provided for @operationSplit.
  ///
  /// In es, this message translates to:
  /// **'división'**
  String get operationSplit;

  /// No description provided for @operationMerge.
  ///
  /// In es, this message translates to:
  /// **'fusión'**
  String get operationMerge;

  /// No description provided for @languageSpanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageEnglish.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get languageEnglish;

  /// No description provided for @languagePortuguese.
  ///
  /// In es, this message translates to:
  /// **'Portugués'**
  String get languagePortuguese;

  /// No description provided for @languageFrench.
  ///
  /// In es, this message translates to:
  /// **'Francés'**
  String get languageFrench;

  /// No description provided for @languageGerman.
  ///
  /// In es, this message translates to:
  /// **'Alemán'**
  String get languageGerman;

  /// No description provided for @languageItalian.
  ///
  /// In es, this message translates to:
  /// **'Italiano'**
  String get languageItalian;

  /// No description provided for @languageRussian.
  ///
  /// In es, this message translates to:
  /// **'Ruso'**
  String get languageRussian;

  /// No description provided for @languageArabic.
  ///
  /// In es, this message translates to:
  /// **'Árabe'**
  String get languageArabic;

  /// No description provided for @languageThai.
  ///
  /// In es, this message translates to:
  /// **'Tailandés'**
  String get languageThai;

  /// No description provided for @languageVietnamese.
  ///
  /// In es, this message translates to:
  /// **'Vietnamita'**
  String get languageVietnamese;

  /// No description provided for @languageHindi.
  ///
  /// In es, this message translates to:
  /// **'Hindi'**
  String get languageHindi;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
