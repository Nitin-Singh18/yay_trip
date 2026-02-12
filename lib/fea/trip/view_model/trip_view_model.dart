import 'package:flutter_riverpod/legacy.dart';
import 'package:yay_trip/data/local_data_source/weather_local_data_source.dart';

import '../../../data/models/destination_weather.dart';
import '../../../data/repository/weather_repository.dart';
import 'trip_state.dart';

final tripViewModel = StateNotifierProvider<TripViewModel, TripState>((ref) {
  final WeatherRepository weatherRepository = WeatherRepository(
    localDataSource: WeatherLocalDataSource(),
  );
  return TripViewModel(weatherRepository);
});


 class TripViewModel extends StateNotifier<TripState> {
  final WeatherRepository repository;

  TripViewModel(this.repository) : super(const TripState());

  Future<void> fetchDestinations(List<String> cities) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final data = await repository.getDestinationsWeather(cities);

      final scoredList = data.map((e) {
        final score = _calculateScore(e);
        return _ScoredDestination(e, score);
      }).toList();

      scoredList.sort((a, b) => b.score.compareTo(a.score));

      final sortedDestinations = scoredList.map((e) => e.destination).toList();

      state = state.copyWith(
        isLoading: false,
        destinations: sortedDestinations,
        recommended: sortedDestinations.isNotEmpty
            ? sortedDestinations.first
            : null,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  int _calculateScore(DestinationWeather weather) {
    int score = 100;

    if (weather.temperature < 10 || weather.temperature > 35) {
      score -= 25;
    } else if (weather.temperature >= 18 && weather.temperature <= 30) {
      score += 10;
    }

    if (weather.rainChance > 60) {
      score -= 30;
    } else if (weather.rainChance > 30) {
      score -= 10;
    }

    if (weather.humidity > 80) {
      score -= 10;
    }

    final condition = weather.condition.toLowerCase();

    if (condition.contains('sunny') || condition.contains('clear')) {
      score += 10;
    }

    if (condition.contains('storm') || condition.contains('snow')) {
      score -= 20;
    }

    return score;
  }
}

class _ScoredDestination {
  final DestinationWeather destination;
  final int score;

  _ScoredDestination(this.destination, this.score);
}
