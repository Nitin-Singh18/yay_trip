import '../../../data/models/destination_weather.dart';

class TripState {
  final bool isLoading;
  final String? error;
  final List<DestinationWeather> destinations;
  final DestinationWeather? recommended;

  const TripState({
    this.isLoading = false,
    this.error,
    this.destinations = const [],
    this.recommended,
  });

  TripState copyWith({
    bool? isLoading,
    String? error,
    List<DestinationWeather>? destinations,
    DestinationWeather? recommended,
  }) {
    return TripState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      destinations: destinations ?? this.destinations,
      recommended: recommended ?? this.recommended,
    );
  }
}
