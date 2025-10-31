import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';
import '../models/forecast.dart';
import '../utils/constants.dart';

class WeatherService {
  /// Lấy thông tin thời tiết hiện tại theo tọa độ
  Future<Weather> getCurrentWeatherByCoordinates(
    double latitude,
    double longitude,
  ) async {
    final url = Uri.parse(
      '${Constants.baseUrl}${Constants.currentWeatherEndpoint}'
      '?lat=$latitude'
      '&lon=$longitude'
      '&appid=${Constants.apiKey}'
      '&units=${Constants.units}'
      '&lang=${Constants.language}',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data);
      } else {
        throw Exception(
          'Không thể tải dữ liệu thời tiết. '
          'Mã lỗi: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Lỗi kết nối: $e');
    }
  }

  /// Lấy thông tin thời tiết hiện tại theo tên thành phố
  Future<Weather> getCurrentWeatherByCity(String cityName) async {
    final url = Uri.parse(
      '${Constants.baseUrl}${Constants.currentWeatherEndpoint}'
      '?q=$cityName'
      '&appid=${Constants.apiKey}'
      '&units=${Constants.units}'
      '&lang=${Constants.language}',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('Không tìm thấy thành phố "$cityName".');
      } else {
        throw Exception(
          'Không thể tải dữ liệu thời tiết. '
          'Mã lỗi: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Lỗi kết nối: $e');
    }
  }

  /// Lấy dự báo thời tiết 5 ngày theo tọa độ
  Future<WeatherForecast> getForecastByCoordinates(
    double latitude,
    double longitude,
  ) async {
    final url = Uri.parse(
      '${Constants.baseUrl}${Constants.forecastEndpoint}'
      '?lat=$latitude'
      '&lon=$longitude'
      '&appid=${Constants.apiKey}'
      '&units=${Constants.units}'
      '&lang=${Constants.language}',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherForecast.fromJson(data);
      } else {
        throw Exception(
          'Không thể tải dự báo thời tiết. '
          'Mã lỗi: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Lỗi kết nối: $e');
    }
  }

  /// Lấy dự báo thời tiết 5 ngày theo tên thành phố
  Future<WeatherForecast> getForecastByCity(String cityName) async {
    final url = Uri.parse(
      '${Constants.baseUrl}${Constants.forecastEndpoint}'
      '?q=$cityName'
      '&appid=${Constants.apiKey}'
      '&units=${Constants.units}'
      '&lang=${Constants.language}',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherForecast.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('Không tìm thấy thành phố "$cityName".');
      } else {
        throw Exception(
          'Không thể tải dự báo thời tiết. '
          'Mã lỗi: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Lỗi kết nối: $e');
    }
  }

  /// Lấy URL icon thời tiết từ OpenWeatherMap
  String getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@4x.png';
  }
}
