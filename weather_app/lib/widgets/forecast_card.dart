import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/forecast.dart';
import '../services/weather_service.dart';

class ForecastCard extends StatelessWidget {
  final WeatherForecast forecast;

  const ForecastCard({
    super.key,
    required this.forecast,
  });

  /// Lấy danh sách dự báo đại diện cho mỗi ngày (1 item/ngày)
  List<ForecastItem> _getDailyForecasts() {
    final Map<String, ForecastItem> dailyForecasts = {};
    final dateFormat = DateFormat('yyyy-MM-dd');

    for (var item in forecast.items) {
      final dateKey = dateFormat.format(item.dateTime);
      
      // Chỉ lấy dự báo vào giữa trưa (12:00)
      if (item.dateTime.hour == 12 || !dailyForecasts.containsKey(dateKey)) {
        dailyForecasts[dateKey] = item;
      }
    }

    return dailyForecasts.values.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dailyForecasts = _getDailyForecasts();

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dự báo 5 ngày',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...dailyForecasts.map(
              (item) => _buildForecastItem(context, item),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForecastItem(BuildContext context, ForecastItem item) {
    final theme = Theme.of(context);
    final dayFormat = DateFormat('EEE, dd/MM', 'vi_VN');
    final weatherService = WeatherService();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          // Ngày
          SizedBox(
            width: 100,
            child: Text(
              dayFormat.format(item.dateTime),
              style: theme.textTheme.bodyLarge,
            ),
          ),

          // Icon
          Image.network(
            weatherService.getWeatherIconUrl(item.icon),
            width: 50,
            height: 50,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.wb_sunny,
                size: 50,
                color: theme.colorScheme.primary,
              );
            },
          ),

          const SizedBox(width: 8),

          // Mô tả
          Expanded(
            child: Text(
              item.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Nhiệt độ
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${item.tempMax.round()}°',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${item.tempMin.round()}°',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
