import 'package:github_mobile/features/repositories/domain/repository_entity.dart';

class RepoFakeList {
  static final List<RepositoryEntity> repositories = [
    RepositoryEntity(
      repositoryName: 'stock_control_fl',
      privateRepo: false,
      starsAmount: 0,
      languages: ['Kotlin','Kotlin'],
    ),
    RepositoryEntity(
      repositoryName: 'CryptoCurrencyFl',
      privateRepo: false,
      starsAmount: 0,
      languages: ['Java','Kotlin',],
    ),
    RepositoryEntity(
      repositoryName: 'BankingApp',
      privateRepo: true,
      starsAmount: 0,
      languages: ['Kotlin','Kotlin',],
    ),
    RepositoryEntity(
      repositoryName: 'BerdaqShayir',
      privateRepo: false,
      starsAmount: 0,
      languages: ['C++','Kotlin','Kotlin',],
    ),
    RepositoryEntity(
      repositoryName: 'CalculatorCompose',
      privateRepo: true,
      starsAmount: 5,
      languages: ['Python','Kotlin','Kotlin',],
    ),
  ];
}
