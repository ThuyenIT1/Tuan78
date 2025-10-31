import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';
import '../models/news_response.dart';
import '../utils/constants.dart';

class NewsService {
  // Get top headlines by category
  Future<List<Article>> getTopHeadlines({
    String category = 'general',
    String country = 'us',
  }) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.topHeadlinesEndpoint}'
        '?country=$country'
        '&category=$category'
        '&pageSize=${ApiConstants.defaultPageSize}'
        '&apiKey=${ApiConstants.apiKey}',
      );

      print('Fetching news from: $url');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final newsResponse = NewsResponse.fromJson(
          json.decode(response.body),
        );

        if (newsResponse.isSuccess) {
          return newsResponse.articles;
        } else {
          throw Exception(newsResponse.message ?? 'Failed to load news');
        }
      } else {
        throw Exception(
          'Failed to load news. Status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error fetching news: $e');
      rethrow;
    }
  }

  // Search news by query
  Future<List<Article>> searchNews(String query) async {
    if (query.trim().isEmpty) {
      return [];
    }

    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.everythingEndpoint}'
        '?q=$query'
        '&sortBy=publishedAt'
        '&pageSize=${ApiConstants.defaultPageSize}'
        '&apiKey=${ApiConstants.apiKey}',
      );

      print('Searching news: $url');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final newsResponse = NewsResponse.fromJson(
          json.decode(response.body),
        );

        if (newsResponse.isSuccess) {
          return newsResponse.articles;
        } else {
          throw Exception(newsResponse.message ?? 'Failed to search news');
        }
      } else {
        throw Exception(
          'Failed to search news. Status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error searching news: $e');
      rethrow;
    }
  }

  // Get all categories news
  Future<Map<String, List<Article>>> getAllCategoriesNews() async {
    Map<String, List<Article>> categoriesNews = {};

    for (String category in ApiConstants.categories) {
      try {
        final articles = await getTopHeadlines(category: category);
        categoriesNews[category] = articles;
      } catch (e) {
        print('Error fetching $category news: $e');
        categoriesNews[category] = [];
      }
    }

    return categoriesNews;
  }
}
