import '../../../l10n/generated/app_localizations.dart';
import '../domain/segment_import_model.dart';

String localizeSegmentRole(AppLocalizations strings, SegmentColumnRole role) =>
    switch (role) {
      SegmentColumnRole.ignored => strings.ignore,
      SegmentColumnRole.source => strings.sourceColumn,
      SegmentColumnRole.translation => strings.currentTranslation,
      SegmentColumnRole.volume => strings.volume,
      SegmentColumnRole.chapter => strings.chapter,
      SegmentColumnRole.page => strings.page,
      SegmentColumnRole.bubble => strings.bubble,
      SegmentColumnRole.proposal => strings.proposal,
      SegmentColumnRole.note => strings.note,
      SegmentColumnRole.character => strings.character,
      SegmentColumnRole.x => strings.coordinateX,
      SegmentColumnRole.y => strings.coordinateY,
      SegmentColumnRole.width => strings.ocrWidth,
      SegmentColumnRole.height => strings.ocrHeight,
    };
