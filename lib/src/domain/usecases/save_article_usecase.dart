import 'package:flutter_clean_architecture/src/core/usecases/usecases.dart';
import 'package:flutter_clean_architecture/src/domain/entities/article.dart';
import 'package:flutter_clean_architecture/src/domain/repositories/articles_repository.dart';

class SaveArticleUseCase implements UseCase<void, Article> {
  final ArticlesRepository _articlesRepository;

  SaveArticleUseCase(this._articlesRepository);

  @override
  Future<void> call({required Article params}) {
    return _articlesRepository.saveArticle(params);
  }
}
