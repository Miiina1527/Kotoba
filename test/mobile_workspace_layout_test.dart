import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/core/database/kotoba_database.dart';
import 'package:kotoba/core/providers/providers.dart';
import 'package:kotoba/features/editor/data/segment_repository.dart';
import 'package:kotoba/features/editor/presentation/project_workspace_page.dart';
import 'package:kotoba/features/projects/data/project_repository.dart';
import 'package:kotoba/l10n/generated/app_localizations.dart';

void main() {
  for (final size in [const Size(390, 820), const Size(820, 390)]) {
    testWidgets('phone editor actions remain accessible at $size', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final database = KotobaDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final id = await ProjectRepository(database).create(
        name: 'Phone layout',
        sourceLanguage: 'en',
        targetLanguage: 'es',
      );
      final doc = await database.select(database.documents).getSingle();
      await SegmentRepository(database).addSegments(doc.id, ['First line']);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(database)],
          child: MaterialApp(
            locale: const Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ProjectWorkspacePage(projectId: id),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('mobile-editor-actions')), findsWidgets);
      await tester.tap(
        find.byKey(const ValueKey('mobile-editor-actions')).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('Pegar texto'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }
}
