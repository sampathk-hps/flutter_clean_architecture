import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/src/core/bloc/bloc_with_state.dart';
import 'package:flutter_clean_architecture/src/core/params/article_request.dart';
import 'package:flutter_clean_architecture/src/core/resources/data_state.dart';
import 'package:flutter_clean_architecture/src/domain/entities/article.dart';
import 'package:flutter_clean_architecture/src/domain/usecases/get_articles_usecase.dart';

part 'remote_articles_event.dart';
part 'remote_articles_state.dart';

class RemoteArticlesBloc
    extends BlocWithState<RemoteArticlesEvent, RemoteArticlesState> {
  final GetArticlesUseCase _getArticlesUseCase;

  RemoteArticlesBloc(this._getArticlesUseCase)
      : super(const RemoteArticlesLoading()) {
    // on<RemoteArticlesEvent>((event, emit) {
    //   log('remote art bloc');
    //   // if (event is GetArticles) {
    //   _getBreakingNewsArticle(event, emit);
    //   // }
    // });
    on<RemoteArticlesEvent>(_getBreakingNewsArticle);
  }
  // RemoteArticlesBloc(this._getArticlesUseCase)
  //     : super(const RemoteArticlesLoading());

  final List<Article> _articles = [];
  int _page = 1;
  static const int _pageSize = 10;

  void _getBreakingNewsArticle(
    RemoteArticlesEvent event,
    Emitter<RemoteArticlesState> emit,
  ) async {
    var dataState =
        await _getArticlesUseCase(params: ArticlesRequestParams(page: _page));
    log('get breaking news: ${dataState is DataSuccess}');
    log('get breaking news data: ${dataState.data?.length}');

    if (dataState is DataSuccess && dataState.data!.isNotEmpty) {
      var articles = dataState.data;
      var noMoreData = articles!.length < _pageSize;
      log('noMoreData : $noMoreData');
      _articles.addAll(articles);
      _page++;

      emit(RemoteArticlesDone(_articles, noMoreData: noMoreData));
    }
    if (dataState is DataFailed) {
      emit(RemoteArticlesError(dataState.error!));
    }
  }

  // @override
  // Stream<RemoteArticlesState> mapEventToState(RemoteArticlesEvent event) async* {
  //   if (event is GetArticles) yield* _getBreakingNewsArticle(event);
  // }

  // Stream<RemoteArticlesState> _getBreakingNewsArticle(
  //   RemoteArticlesEvent event,
  // ) async* {
  //   log('runBlocProcess');
  //   yield* runBlocProcess(() async* {
  //     log('running _getBreakingNewsArticle');
  //     var dataState =
  //         await _getArticlesUseCase(params: ArticlesRequestParams(page: _page));
  //     log('dataState: $dataState');
  //
  //     if (dataState is DataSuccess && dataState.data!.isNotEmpty) {
  //       var articles = dataState.data;
  //       var noMoreData = articles!.length < _pageSize;
  //       _articles.addAll(articles);
  //       _page++;
  //
  //       yield RemoteArticlesDone(_articles, noMoreData: noMoreData);
  //       // emit(RemoteArticlesDone(_articles, noMoreData: noMoreData));
  //     }
  //     if (dataState is DataFailed) {
  //       yield RemoteArticlesError(dataState.error!);
  //       // emit(RemoteArticlesError(dataState.error!));
  //     }
  //   });
  // }
}
