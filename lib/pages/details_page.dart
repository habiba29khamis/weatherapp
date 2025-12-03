import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/weather_provider.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  String _formatTime(int timestamp, int tzOffset) {
    final dt = DateTime.fromMillisecondsSinceEpoch((timestamp + tzOffset) * 1000, isUtc: true);
    return DateFormat.Hm().format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<WeatherProvider>(context);
    final w = prov.current;
    return Scaffold(
      appBar: AppBar(title: const Text('Weather Details')),
      body: w == null
          ? const Center(child: Text('No weather loaded'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  Text(w.cityName, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Image.network('https://openweathermap.org/img/wn/\${w.icon}@4x.png', width: 150, height: 150),
                  Text('\${w.temp.toStringAsFixed(1)}°', style: const TextStyle(fontSize: 40)),
                  Text(w.description, style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 12),
                  Text('Feels like: \${w.feelsLike.toStringAsFixed(1)}'),
                  Text('Humidity: \${w.humidity}%'),
                  Text('Wind speed: \${w.windSpeed}'),
                  const SizedBox(height: 12),
                  Text('Sunrise: ' + _formatTime(w.sunrise, w.timezone)),
                  Text('Sunset: ' + _formatTime(w.sunset, w.timezone)),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.favorite),
                    label: const Text('Save to favorites'),
                    onPressed: () {
                      prov.addFavorite(w.cityName);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved to favorites')));
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
