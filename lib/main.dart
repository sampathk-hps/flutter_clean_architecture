import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/src/config/routes/app_routes.dart';
import 'package:flutter_clean_architecture/src/config/themes/app_theme.dart';
import 'package:flutter_clean_architecture/src/core/utils/constants.dart';
import 'package:flutter_clean_architecture/src/injector.dart';
import 'package:flutter_clean_architecture/src/presentation/blocs/remote_articles/remote_articles_bloc.dart';
import 'package:flutter_clean_architecture/src/presentation/views/breaking_news/breaking_news_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemoteArticlesBloc>(
      lazy: false,
      create: (_) => injector()..add(const GetArticles()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: kMaterialAppTitle,
        theme: AppTheme.light,
        initialRoute: BreakingNewsView.routeName,
        onGenerateRoute: AppRoutes.onGenerateRoutes,
      ),
    );
  }
}
