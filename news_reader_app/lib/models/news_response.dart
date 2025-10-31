import 'article.dart';

class NewsResponse {
  final String status;
  final int? totalResults;
  final List<Article> articles;
  final String? code;
  final String? message;

  NewsResponse({
    required this.status,
    this.totalResults,
    required this.articles,
    this.code,
    this.message,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    var articlesJson = json['articles'] as List? ?? [];
    List<Article> articles = articlesJson
        .map((articleJson) => Article.fromJson(articleJson))
        .toList();

    return NewsResponse(
      status: json['status'] as String? ?? 'error',
      totalResults: json['totalResults'] as int?,
      articles: articles,
      code: json['code'] as String?,
      message: json['message'] as String?,
    );
  }

  bool get isSuccess => status == 'ok';
  bool get hasArticles => articles.isNotEmpty;
}
