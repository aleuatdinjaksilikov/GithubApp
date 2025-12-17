class RepositoryEntity {
  final String repositoryName;
  final bool privateRepo;
  final int starsAmount;
  final List<String> languages;

  RepositoryEntity({
    required this.repositoryName,
    required this.privateRepo,
    required this.starsAmount,
    required this.languages,
  });
}
