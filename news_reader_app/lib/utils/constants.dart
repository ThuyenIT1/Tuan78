class ApiConstants {
  // NewsAPI Key
  static const String apiKey = '6953f7b2bbdb4e22a65057da76f10747';
  
  // Base URL
  static const String baseUrl = 'https://newsapi.org/v2';
  
  // Endpoints
  static const String topHeadlinesEndpoint = '/top-headlines';
  static const String everythingEndpoint = '/everything';
  
  // Default parameters
  static const String defaultCountry = 'us';
  static const int defaultPageSize = 20;
  
  // Categories
  static const List<String> categories = [
    'general',
    'business',
    'entertainment',
    'health',
    'science',
    'sports',
    'technology',
  ];
}
