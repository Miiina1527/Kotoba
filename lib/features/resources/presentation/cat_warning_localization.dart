import '../../../l10n/generated/app_localizations.dart';
import '../domain/cat_exchange.dart';

String localizeCatWarning(AppLocalizations strings, CatExchangeWarning issue) =>
    switch (issue) {
      CatExchangeWarning.tmxMetadata => strings.tmxMetadataWarning,
      CatExchangeWarning.tmxInline => strings.tmxInlineWarning,
      CatExchangeWarning.tbxMetadata => strings.tbxMetadataWarning,
      CatExchangeWarning.xliffMetadata => strings.xliffMetadataWarning,
    };
