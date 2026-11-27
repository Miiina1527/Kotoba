enum ProjectProblemKind {
  projectName,
  languagesRequired,
  languagesMustDiffer,
  emptyName,
  documentTitle,
  memoryPairs,
}

class ProjectArgumentError extends ArgumentError {
  ProjectArgumentError(this.kind, super.message);
  final ProjectProblemKind kind;
}
