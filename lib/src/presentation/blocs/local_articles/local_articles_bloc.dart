import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_clean_architecture/src/domain/entities/article.dart';
import 'package:flutter_clean_architecture/src/domain/usecases/get_saved_articles_usecase.dart';
import 'package:flutter_clean_architecture/src/domain/usecases/remove_article_usecase.dart';
import 'package:flutter_clean_architecture/src/domain/usecases/save_article_usecase.dart';

part 'local_articles_event.dart';
part 'local_articles_state.dart';

class LocalArticlesBloc extends Bloc<LocalArticlesEvent, LocalArticlesState> {
  final GetSavedArticlesUseCase _getSavedArticlesUseCase;
  final SaveArticleUseCase _saveArticleUseCase;
  final RemoveArticleUseCase _removeArticleUseCase;

  LocalArticlesBloc(
    this._getSavedArticlesUseCase,
    this._saveArticleUseCase,
    this._removeArticleUseCase,
  ) : super(const LocalArticlesLoading()) {
    on<GetAllSavedArticles>((event, emit) async {
      emit(LocalArticlesDone(List.of(await _getAllSavedArticles())));
    });

    on<RemoveArticle>((event, emit) async {
      if (event.article != null) {
        await _removeArticleUseCase(params: event.article!);
      }
      emit(LocalArticlesDone(List.of(await _getAllSavedArticles())));
    });

    on<SaveArticle>((event, emit) async {
      if (event.article != null) {
        await _saveArticleUseCase(params: event.article!);
      }
      emit(LocalArticlesDone(List.of(await _getAllSavedArticles())));
    });

    // on<LocalArticlesEvent>((event, emit) async {
    //   if (event is GetAllSavedArticles) {
    //     emit(LocalArticlesDone(List.of(await _getAllSavedArticles())));
    //   }
    //   if (event is RemoveArticle) {
    //     if (event.article != null) {
    //       await _removeArticleUseCase(params: event.article!);
    //     }
    //     emit(LocalArticlesDone(List.of(await _getAllSavedArticles())));
    //   }
    //   if (event is SaveArticle) {
    //     if (event.article != null) {
    //       await _saveArticleUseCase(params: event.article!);
    //     }
    //     emit(LocalArticlesDone(List.of(await _getAllSavedArticles())));
    //   }
    // });
  }

  Future<List<Article>> _getAllSavedArticles() async {
    var articles = await _getSavedArticlesUseCase();
    return articles;
  }

  // void _getAllSavedArticles(Emitter<LocalArticlesState> emit) async {
  //   var articles = await _getSavedArticlesUseCase();
  //   emit(LocalArticlesDone(List.of(articles)));
  // }
}
