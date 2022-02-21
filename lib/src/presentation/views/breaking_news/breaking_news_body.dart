import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/src/domain/entities/article.dart';
import 'package:flutter_clean_architecture/src/presentation/blocs/remote_articles/remote_articles_bloc.dart';
import 'package:flutter_clean_architecture/src/presentation/views/article_details/article_details_view.dart';
import 'package:flutter_clean_architecture/src/presentation/widgets/article_widget.dart';
import 'package:ionicons/ionicons.dart';

class BreakingNewsBody extends StatelessWidget {
  final ScrollController scrollController;
  const BreakingNewsBody({Key? key, required this.scrollController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteArticlesBloc, RemoteArticlesState>(
      builder: (_, state) {
        log('state is ${state is RemoteArticlesDone}');

        if (state is RemoteArticlesLoading) {
          return const Center(child: CupertinoActivityIndicator());
        }
        if (state is RemoteArticlesError) {
          return const Center(child: Icon(Ionicons.refresh));
        }
        if (state is RemoteArticlesDone) {
          return _buildArticle(
            scrollController,
            state.articles!,
            state.noMoreData!,
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildArticle(
    ScrollController scrollController,
    List<Article> articles,
    bool noMoreData,
  ) {
    return ListView(
      controller: scrollController,
      children: [
        ...List<Widget>.from(
          articles.map(
            (e) => Builder(
              builder: (context) => ArticleWidget(
                article: e,
                onArticlePressed: (e) => _onArticlePressed(context, e),
              ),
            ),
          ),
        ),

        // add Loading (circular progress indicator at the end),
        // if there are more items to be loaded
        if (noMoreData) ...[
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(14),
            child: const Text(
              '--- End of Data ---',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ] else ...[
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: CupertinoActivityIndicator(),
          ),
        ]
      ],
    );
  }

  void _onArticlePressed(BuildContext context, Article article) {
    Navigator.pushNamed(context, ArticleDetailsView.routeName,
        arguments: article);
  }
}
