import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../models/forecast.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/weather_details_card.dart';
import '../widgets/forecast_card.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final LocationService _locationService = LocationService();
  final WeatherService _weatherService = WeatherService();
  
  Weather? _currentWeather;
  WeatherForecast? _forecast;
  bool _isLoading = true;
  String? _errorMessage;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadWeatherByLocation();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Tải thời tiết dựa trên vị trí hiện tại
  Future<void> _loadWeatherByLocation() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Lấy tọa độ hiện tại
      final coordinates = await _locationService.getCurrentCoordinates();
      final latitude = coordinates['latitude']!;
      final longitude = coordinates['longitude']!;

      // Lấy thời tiết hiện tại và dự báo
      final weather = await _weatherService.getCurrentWeatherByCoordinates(
        latitude,
        longitude,
      );
      final forecast = await _weatherService.getForecastByCoordinates(
        latitude,
        longitude,
      );

      setState(() {
        _currentWeather = weather;
        _forecast = forecast;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  /// Tải thời tiết theo tên thành phố
  Future<void> _loadWeatherByCity(String cityName) async {
    if (cityName.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Lấy thời tiết hiện tại và dự báo
      final weather = await _weatherService.getCurrentWeatherByCity(cityName);
      final forecast = await _weatherService.getForecastByCity(cityName);

      setState(() {
        _currentWeather = weather;
        _forecast = forecast;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  /// Hiển thị dialog tìm kiếm thành phố
  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tìm kiếm thành phố'),
          content: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              hintText: 'Nhập tên thành phố (vd: Hanoi, Tokyo)',
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (value) {
              Navigator.pop(context);
              _loadWeatherByCity(value);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                _loadWeatherByCity(_searchController.text);
              },
              child: const Text('Tìm kiếm'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearchDialog,
            tooltip: 'Tìm kiếm thành phố',
          ),
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: _loadWeatherByLocation,
            tooltip: 'Vị trí hiện tại',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _currentWeather != null
            ? () async {
                if (_searchController.text.isNotEmpty) {
                  await _loadWeatherByCity(_searchController.text);
                } else {
                  await _loadWeatherByLocation();
                }
              }
            : _loadWeatherByLocation,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Đang tải dữ liệu thời tiết...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Đã xảy ra lỗi',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _loadWeatherByLocation,
                icon: const Icon(Icons.refresh),
                label: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    if (_currentWeather == null || _forecast == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cloud_off,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            const Text('Không có dữ liệu thời tiết'),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _loadWeatherByLocation,
              icon: const Icon(Icons.refresh),
              label: const Text('Tải lại'),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CurrentWeatherCard(weather: _currentWeather!),
        const SizedBox(height: 16),
        WeatherDetailsCard(weather: _currentWeather!),
        const SizedBox(height: 16),
        ForecastCard(forecast: _forecast!),
        const SizedBox(height: 16),
      ],
    );
  }
}
