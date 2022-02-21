import 'package:flutter_clean_architecture/src/core/usecases/usecases.dart';
import 'package:flutter_clean_architecture/src/domain/entities/article.dart';
import 'package:flutter_clean_architecture/src/domain/repositories/articles_repository.dart';

class GetSavedArticlesUseCase implements UseCase<List<Article>, void> {
  final ArticlesRepository _articlesRepository;

  GetSavedArticlesUseCase(this._articlesRepository);

  @override
  Future<List<Article>> call({void params}) {
    return _articlesRepository.getSavedArticles();
  }
}
