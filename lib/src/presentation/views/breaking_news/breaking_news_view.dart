import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/src/core/bloc/bloc_with_state.dart';
import 'package:flutter_clean_architecture/src/presentation/blocs/remote_articles/remote_articles_bloc.dart';
import 'package:flutter_clean_architecture/src/presentation/views/breaking_news/breaking_news_body.dart';
import 'package:flutter_clean_architecture/src/presentation/views/saved_articles/saved_articles_view.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ionicons/ionicons.dart';

class BreakingNewsView extends HookWidget {
  static const routeName = '/BreakingNewsView';

  const BreakingNewsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var scrollController = useScrollController();

    useEffect(() {
      scrollController
          .addListener(() => _onScrollListener(context, scrollController));
      return scrollController.dispose;
    }, [scrollController]);

    return Scaffold(
      appBar: _buildAppBar(),
      body: BreakingNewsBody(
        scrollController: scrollController,
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        'Daily News',
        style: TextStyle(
          color: Colors.black,
        ),
      ),
      actions: [
        Builder(
          builder: (context) => GestureDetector(
            onTap: () => _onShowSavedArticlesViewTapped(context),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: Icon(Ionicons.bookmark, color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }

  void _onScrollListener(
      BuildContext context, ScrollController scrollController) {
    var maxScroll = scrollController.position.maxScrollExtent;
    var currentScroll = scrollController.position.pixels;
    var remoteArticleBloc = BlocProvider.of<RemoteArticlesBloc>(context);
    var state = remoteArticleBloc.blocProcessState;

    if (currentScroll == maxScroll && state == BlocProcessState.idle) {
      remoteArticleBloc.add(const GetArticles());
    }
  }

  void _onShowSavedArticlesViewTapped(BuildContext context) {
    Navigator.pushNamed(context, SavedArticlesView.routeName);
  }
}
