import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<WeatherProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather - Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, '/favorites'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _ctrl,
              decoration: InputDecoration(
                hintText: 'Search city (e.g. London)',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    final q = _ctrl.text.trim();
                    if (q.isNotEmpty) prov.searchCity(q);
                  },
                ),
              ),
              onSubmitted: (v) {
                if (v.trim().isNotEmpty) prov.searchCity(v.trim());
              },
            ),
            const SizedBox(height: 16),
            if (prov.loading) const CircularProgressIndicator(),
            if (!prov.loading && prov.current != null)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/details');
                  },
                  child: WeatherTile(weather: prov.current!),
                ),
              ),
            if (!prov.loading && prov.current == null)
              const Expanded(
                child: Center(child: Text('Search for a city to see weather')),
              )
          ],
        ),
      ),
    );
  }
}
