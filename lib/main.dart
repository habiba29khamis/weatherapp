import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/weather_provider.dart';
import 'pages/home_page.dart';
import 'pages/favorites_page.dart';
import 'pages/settings_page.dart';
import 'pages/details_page.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(),
      child: Consumer<WeatherProvider>(
        builder: (context, prov, _) {
          return MaterialApp(
            title: 'Weather App',
            theme: ThemeData.light(),
            initialRoute: '/',
            routes: {
              '/': (_) => const HomePage(),
              '/favorites': (_) => const FavoritesPage(),
              '/settings': (_) => const SettingsPage(),
              '/details': (_) => const DetailsPage(),
            },
          );
        },
      ),
    );
  }
}
