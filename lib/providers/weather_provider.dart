import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather.dart';
import '../services/api_service.dart';

class WeatherProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  Weather? current;
  bool loading = false;
  String units = 'metric'; // 'metric' or 'imperial'
  List<String> favorites = [];

  WeatherProvider() {
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final sp = await SharedPreferences.getInstance();
    units = sp.getString('units') ?? 'metric';
    favorites = sp.getStringList('favorites') ?? [];
    notifyListeners();
  }

  Future<void> setUnits(String u) async {
    units = u;
    final sp = await SharedPreferences.getInstance();
    await sp.setString('units', units);
    notifyListeners();
  }

  Future<void> searchCity(String city) async {
    loading = true;
    notifyListeners();
    try {
      final w = await _api.fetchWeatherByCity(city, units: units);
      current = w;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> addFavorite(String city) async {
    if (!favorites.contains(city)) {
      favorites.add(city);
      final sp = await SharedPreferences.getInstance();
      await sp.setStringList('favorites', favorites);
      notifyListeners();
    }
  }

  Future<void> removeFavorite(String city) async {
    favorites.remove(city);
    final sp = await SharedPreferences.getInstance();
    await sp.setStringList('favorites', favorites);
    notifyListeners();
  }

  Future<void> fetchFavoriteWeather(String city) async {
    loading = true;
    notifyListeners();
    try {
      final w = await _api.fetchWeatherByCity(city, units: units);
      current = w;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
