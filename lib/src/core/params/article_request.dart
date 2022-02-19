import 'package:flutter_clean_architecture/src/core/utils/constants.dart';

class ArticlesRequestParams {
  final String apiKey;
  final String country;
  final String category;
  final int page;
  final int pageSize;

  const ArticlesRequestParams({
    this.apiKey = kApiKey,
    this.country = 'in',
    this.category = 'general',
    this.page = 1,
    this.pageSize = 10,
  });
}
