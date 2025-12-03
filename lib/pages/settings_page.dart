import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<WeatherProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Temperature unit'),
            ListTile(
              title: const Text('Metric (°C)'),
              leading: Radio<String>(
                value: 'metric',
                groupValue: prov.units,
                onChanged: (v) {
                  if (v != null) prov.setUnits(v);
                },
              ),
            ),
            ListTile(
              title: const Text('Imperial (°F)'),
              leading: Radio<String>(
                value: 'imperial',
                groupValue: prov.units,
                onChanged: (v) {
                  if (v != null) prov.setUnits(v);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
