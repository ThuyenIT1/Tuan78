class ForecastItem {
  final DateTime dateTime;
  final double temperature;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double windSpeed;
  final String description;
  final String icon;
  final String main;

  ForecastItem({
    required this.dateTime,
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.icon,
    required this.main,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      dateTime: DateTime.fromMillisecondsSinceEpoch(
        json['dt'] * 1000,
        isUtc: true,
      ).toLocal(),
      temperature: (json['main']['temp'] as num).toDouble(),
      tempMin: (json['main']['temp_min'] as num).toDouble(),
      tempMax: (json['main']['temp_max'] as num).toDouble(),
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '01d',
      main: json['weather'][0]['main'] ?? 'Clear',
    );
  }
}

class WeatherForecast {
  final String cityName;
  final String countryCode;
  final List<ForecastItem> items;

  WeatherForecast({
    required this.cityName,
    required this.countryCode,
    required this.items,
  });

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    final List<dynamic> list = json['list'];
    final items = list.map((item) => ForecastItem.fromJson(item)).toList();

    return WeatherForecast(
      cityName: json['city']['name'] ?? 'Unknown',
      countryCode: json['city']['country'] ?? '',
      items: items,
    );
  }
}
