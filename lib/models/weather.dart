class Weather {
  final String cityName;
  final double temp;
  final String description;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final int sunrise;
  final int sunset;
  final int timezone;
  final String icon;

  Weather({
    required this.cityName,
    required this.temp,
    required this.description,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.sunrise,
    required this.sunset,
    required this.timezone,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'] ?? '',
      temp: (json['main']?['temp'] ?? 0).toDouble(),
      description: (json['weather'] != null && json['weather'].length > 0) ? json['weather'][0]['description'] : '',
      feelsLike: (json['main']?['feels_like'] ?? 0).toDouble(),
      humidity: (json['main']?['humidity'] ?? 0).toInt(),
      windSpeed: (json['wind']?['speed'] ?? 0).toDouble(),
      sunrise: json['sys']?['sunrise'] ?? 0,
      sunset: json['sys']?['sunset'] ?? 0,
      timezone: json['timezone'] ?? 0,
      icon: (json['weather'] != null && json['weather'].length > 0) ? json['weather'][0]['icon'] : '',
    );
  }
}
