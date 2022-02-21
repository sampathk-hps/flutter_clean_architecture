import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/src/domain/entities/article.dart';
import 'package:flutter_clean_architecture/src/presentation/views/article_details/article_details_view.dart';
import 'package:flutter_clean_architecture/src/presentation/views/breaking_news/breaking_news_view.dart';
import 'package:flutter_clean_architecture/src/presentation/views/saved_articles/saved_articles_view.dart';

class AppRoutes {
  static Route onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case BreakingNewsView.routeName:
        return _materialRoute(const BreakingNewsView());
      case ArticleDetailsView.routeName:
        return _materialRoute(
            ArticleDetailsView(article: settings.arguments as Article));
      case SavedArticlesView.routeName:
        return _materialRoute(const SavedArticlesView());
      default:
        return _materialRoute(const Scaffold());
    }
  }

  static Route<dynamic> _materialRoute(Widget view) {
    return MaterialPageRoute(builder: (_) => view);
  }
}
