class DestinationWeather {
  final String city;
  final int temperature;
  final int rainChance;
  final int humidity;
  final String condition;

  const DestinationWeather({
    required this.city,
    required this.temperature,
    required this.rainChance,
    required this.humidity,
    required this.condition,
  });

  factory DestinationWeather.fromJson(Map<String, dynamic> json) {
    return DestinationWeather(
      city: json["city"],
      temperature: json["temperature"],
      humidity: json["humidity"],
      condition: json["condition"],
      rainChance: json["rainChance"],
    );
  }
}
