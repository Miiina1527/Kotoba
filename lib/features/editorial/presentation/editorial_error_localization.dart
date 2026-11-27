import '../../../l10n/generated/app_localizations.dart';
import '../data/editorial_problem.dart';

String localizeEditorialError(AppLocalizations strings, Object error) {
  if (error is! EditorialProblem) return '$error';
  return switch (error.kind) {
    EditorialProblemKind.unknownModule => strings.editorialUnknownModule(
      error.value!,
    ),
    EditorialProblemKind.emptyNote => strings.editorialEmptyNote,
    EditorialProblemKind.noteContext => strings.editorialNoteContext,
    EditorialProblemKind.unknownNoteType => strings.editorialUnknownNoteType(
      error.value!,
    ),
    EditorialProblemKind.noteTargetMissing =>
      strings.editorialNoteTargetMissing,
    EditorialProblemKind.segmentMissing => strings.editorialSegmentMissing,
    EditorialProblemKind.characterNotLinked =>
      strings.editorialCharacterNotLinked,
    EditorialProblemKind.emptyProposal => strings.editorialEmptyProposal,
    EditorialProblemKind.emptyCollection => strings.editorialEmptyCollection,
    EditorialProblemKind.collectionLanguages =>
      strings.editorialCollectionLanguages,
    EditorialProblemKind.emptyName => strings.editorialEmptyName,
    EditorialProblemKind.emptyAlias => strings.editorialEmptyAlias,
    EditorialProblemKind.sameCharacter => strings.editorialSameCharacter,
    EditorialProblemKind.invalidRelation => strings.editorialInvalidRelation,
  };
}
