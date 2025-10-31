class Weather {
  final String cityName;
  final String countryCode;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final String description;
  final String icon;
  final String main; // Main weather condition (Clear, Clouds, Rain, etc.)
  final DateTime timestamp;
  final DateTime dateTime; // Alias for timestamp
  final double? tempMin;
  final double? tempMax;
  final int visibility; // Visibility in meters

  Weather({
    required this.cityName,
    required this.countryCode,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.description,
    required this.icon,
    required this.main,
    required this.timestamp,
    required this.visibility,
    this.tempMin,
    this.tempMax,
  }) : dateTime = timestamp;

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'] ?? 'Unknown',
      countryCode: json['sys']['country'] ?? '',
      temperature: (json['main']['temp'] as num).toDouble(),
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      pressure: json['main']['pressure'],
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '01d',
      main: json['weather'][0]['main'] ?? 'Clear',
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        json['dt'] * 1000,
        isUtc: true,
      ).toLocal(),
      visibility: json['visibility'] ?? 10000,
      tempMin: json['main']['temp_min'] != null
          ? (json['main']['temp_min'] as num).toDouble()
          : null,
      tempMax: json['main']['temp_max'] != null
          ? (json['main']['temp_max'] as num).toDouble()
          : null,
    );
  }
}
