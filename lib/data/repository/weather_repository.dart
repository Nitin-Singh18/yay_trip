import 'package:yay_trip/data/local_data_source/weather_local_data_source.dart';

import '../models/destination_weather.dart';

class WeatherRepository {
  final WeatherLocalDataSource _localDataSource;

  WeatherRepository({required WeatherLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  Future<List<DestinationWeather>> getDestinationsWeather(
    List<String> cities,
  ) async {
    final destinations = await _localDataSource.getAllDestinationsWeather();

    return destinations.where((item) => cities.contains(item.city)).toList();
  }
}
