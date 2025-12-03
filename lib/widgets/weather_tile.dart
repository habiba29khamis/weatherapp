import 'package:flutter/material.dart';
import '../models/weather.dart';

class WeatherTile extends StatelessWidget {
  final Weather weather;
  const WeatherTile({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final iconUrl = 'https://openweathermap.org/img/wn/\${weather.icon}@2x.png';
    return Card(
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(weather.cityName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Image.network(iconUrl, width: 80, height: 80),
            Text('\${weather.temp.toStringAsFixed(1)}°', style: const TextStyle(fontSize: 28)),
            Text(weather.description),
            const SizedBox(height: 8),
            Text('Feels like: \${weather.feelsLike.toStringAsFixed(1)}'),
          ],
        ),
      ),
    );
  }
}
