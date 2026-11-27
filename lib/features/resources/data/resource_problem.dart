enum ResourceProblemKind {
  emptyName,
  memoryLanguages,
  memoryLimit,
  noPairs,
  missingTerm,
  noTerms,
  termLimit,
  glossaryLanguages,
}

class ResourceArgumentError extends ArgumentError {
  ResourceArgumentError(this.kind, super.message);
  final ResourceProblemKind kind;
}
