import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/features/editor/domain/script_exporter.dart';
import 'package:kotoba/features/editor/domain/segment_import_model.dart';
import 'package:kotoba/features/editor/presentation/segment_role_localization.dart';
import 'package:kotoba/features/editor/presentation/script_export_error_localization.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  final segment = Segment(
    id: 's1',
    documentId: 'd1',
    position: 0,
    sourceText: '「勇者」\nsaid "go"',
    draftText: '¡Vamos!',
    status: 'pending',
    metadata: '{}',
    confirmedVersionId: null,
    isActive: true,
    provenance: null,
    createdAt: 0,
    updatedAt: 0,
  );

  test('CSV cita correctamente comillas, saltos de linea y caracteres CJK', () {
    expect(
      exportSegments(
        [segment],
        format: ScriptExportFormat.csv,
        fields: const ScriptExportFields(status: true),
      ),
      '"Fuente","Traduccion","Estado"\r\n'
      '"「勇者」\nsaid ""go""","¡Vamos!","pending"',
    );
  });

  test(
    'exporta encabezados en el idioma elegido y conserva los originales',
    () {
      final strings = lookupAppLocalizations(const Locale('en'));
      expect(
        exportSegments(
          [segment],
          format: ScriptExportFormat.csv,
          fields: const ScriptExportFields(status: true),
          sourceLabel: strings.sourceColumn,
          translationLabel: strings.translation,
          statusLabel: strings.status,
        ),
        startsWith('"Source text","Translation","Status"'),
      );
      const template = SegmentImportTemplate(
        headers: ['', 'Traducción original'],
        roles: [SegmentColumnRole.source, SegmentColumnRole.translation],
        hasHeader: true,
        delimiter: ',',
      );
      expect(
        exportSegments(
          [segment],
          format: ScriptExportFormat.imported,
          fields: const ScriptExportFields(),
          template: template,
          roleLabel: (role) => localizeSegmentRole(strings, role),
        ),
        startsWith('Source text,Traducción original'),
      );
      expect(
        localizeScriptExportError(
          strings,
          const SegmentTemplateException(
            SegmentTemplateProblem.incomplete,
            'original',
          ),
        ),
        'The import template is incomplete.',
      );
    },
  );

  test('TXT exporta los campos elegidos y rechaza omitir contenido', () {
    expect(
      exportSegments(
        [segment],
        format: ScriptExportFormat.txt,
        fields: const ScriptExportFields(source: false, status: true),
      ),
      '#1\nTraduccion: ¡Vamos!\nEstado: pending',
    );
    expect(
      () => exportSegments(
        [segment],
        format: ScriptExportFormat.tsv,
        fields: const ScriptExportFields(source: false, translation: false),
      ),
      throwsArgumentError,
    );
  });

  test('reexporta columnas importadas y genera TSV de Clip Studio', () {
    final imported = segment.copyWith(
      metadata:
          '{"page":"2","character":"Yuki","ocr":{"x":0.1,"y":0.2,"width":0.3,"height":0.4},"importedColumns":["origen","traduccion","2","Sugerencia"]}',
    );
    const template = SegmentImportTemplate(
      headers: ['Origen', 'Traducción', 'Página', 'Propuesta:Alice'],
      roles: [
        SegmentColumnRole.source,
        SegmentColumnRole.translation,
        SegmentColumnRole.page,
        SegmentColumnRole.proposal,
      ],
      hasHeader: true,
      delimiter: ',',
    );
    expect(
      exportSegments(
        [imported],
        format: ScriptExportFormat.imported,
        fields: const ScriptExportFields(),
        template: template,
      ),
      'Origen,Traducción,Página,Propuesta:Alice\r\n'
      '"「勇者」\nsaid ""go""",¡Vamos!,2,Sugerencia',
    );
    expect(
      exportSegments(
        [imported],
        format: ScriptExportFormat.clipStudioScript,
        fields: const ScriptExportFields(),
      ),
      'Page\tSource\tTranslation\tCharacter\tX\tY\tWidth\tHeight\r\n'
      '2\t「勇者」 said "go"\t¡Vamos!\tYuki\t0.1\t0.2\t0.3\t0.4',
    );
  });
}
