enum EditorialProblemKind {
  unknownModule,
  emptyNote,
  noteContext,
  unknownNoteType,
  noteTargetMissing,
  segmentMissing,
  characterNotLinked,
  emptyProposal,
  emptyCollection,
  collectionLanguages,
  emptyName,
  emptyAlias,
  sameCharacter,
  invalidRelation,
}

abstract interface class EditorialProblem {
  EditorialProblemKind get kind;
  String? get value;
}

class EditorialArgumentError extends ArgumentError implements EditorialProblem {
  EditorialArgumentError(this.kind, super.message, {this.value});
  @override
  final EditorialProblemKind kind;
  @override
  final String? value;
}

class EditorialStateError extends StateError implements EditorialProblem {
  EditorialStateError(this.kind, super.message, {this.value});
  @override
  final EditorialProblemKind kind;
  @override
  final String? value;
}
