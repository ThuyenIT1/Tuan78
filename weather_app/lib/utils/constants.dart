class Constants {
  // OpenWeatherMap API
  // Free API key - Sign up at https://openweathermap.org/api
  // Thay YOUR_API_KEY_HERE bằng API key của bạn
  static const String apiKey = 'a17c01b93b4351d90020510a776a8cf1';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  
  // Endpoints
  static const String currentWeatherEndpoint = '/weather';
  static const String forecastEndpoint = '/forecast';
  
  // Default settings
  static const String units = 'metric'; // Celsius
  static const String language = 'vi'; // Vietnamese
  
  // Icon URLs
  static String getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }
}
