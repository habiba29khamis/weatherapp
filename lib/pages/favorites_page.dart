import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_tile.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<WeatherProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: prov.favorites.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.builder(
              itemCount: prov.favorites.length,
              itemBuilder: (context, index) {
                final city = prov.favorites[index];
                return ListTile(
                  title: Text(city),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      prov.removeFavorite(city);
                    },
                  ),
                  onTap: () async {
                    await prov.fetchFavoriteWeather(city);
                    Navigator.pushNamed(context, '/details');
                  },
                );
              },
            ),
    );
  }
}
