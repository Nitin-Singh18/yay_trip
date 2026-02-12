import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/destination_weather.dart';

class WeatherLocalDataSource {
  static const String _assetPath = 'assets/weather_mock.json';

  Future<List<DestinationWeather>> getAllDestinationsWeather() async {
    try {
      final jsonString = await rootBundle.loadString(_assetPath);

      final Map<String, dynamic> decoded = json.decode(jsonString);

      final List destinations = decoded['destinations'];

      return destinations.map((e) => DestinationWeather.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Failed to load local weather data: $e');
    }
  }
}
