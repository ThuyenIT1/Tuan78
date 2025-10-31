import 'package:flutter/material.dart';
import '../models/weather.dart';

class WeatherDetailsCard extends StatelessWidget {
  final Weather weather;

  const WeatherDetailsCard({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
              'Chi tiết thời tiết',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _buildDetailRow(
              context,
              icon: Icons.water_drop,
              label: 'Độ ẩm',
              value: '${weather.humidity}%',
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              context,
              icon: Icons.air,
              label: 'Tốc độ gió',
              value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              context,
              icon: Icons.compress,
              label: 'Áp suất',
              value: '${weather.pressure} hPa',
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              context,
              icon: Icons.visibility,
              label: 'Tầm nhìn xa',
              value: '${(weather.visibility / 1000).toStringAsFixed(1)} km',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: theme.colorScheme.primary,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
        ),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
