import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';
import '../config.dart';

class ApiService {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<Weather> fetchWeatherByCity(String city, {String units = 'metric'}) async {
    final uri = Uri.parse('\$baseUrl?q=\$city&units=\$units&appid=\$OPENWEATHER_API_KEY');
    final resp = await http.get(uri).timeout(const Duration(seconds: 10));
    if (resp.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(resp.body);
      return Weather.fromJson(json);
    } else {
      throw Exception('API error: \${resp.statusCode} - \${resp.reasonPhrase}');
    }
  }
}
