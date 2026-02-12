import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../data/models/destination_weather.dart';
import 'view_model/trip_view_model.dart';
import 'widgets/k_textfield.dart';

class TripView extends ConsumerStatefulWidget {
  const TripView({super.key});

  @override
  ConsumerState<TripView> createState() => _TripScreenState();
}

class _TripScreenState extends ConsumerState<TripView> {
  final TextEditingController _cityController = TextEditingController();
  final List<String> _cities = [];

  void _addCity() {
    final city = _cityController.text..trim()..toLowerCase();
    if (city.isEmpty) return;

    setState(() {
      _cities.add(city);
    });

    _cityController.clear();
  }

  void _fetchWeather() {
    if (_cities.isEmpty) return;

    ref.read(tripViewModel.notifier).fetchDestinations(_cities);
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(tripViewModel);

    return Scaffold(
      appBar: AppBar(title: const Text("Yay Weather"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            KTextfield(
              controller: _cityController,
              onSubmitted: (_) => _addCity(),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _addCity,
                child: const Text("Add City"),
              ),
            ),

            const SizedBox(height: 10),

            if (_cities.isNotEmpty)
              Wrap(
                spacing: 8,
                children: _cities
                    .map(
                      (city) => Chip(
                        label: Text(city),
                        deleteIcon: const Icon(Icons.close),
                        onDeleted: () {
                          setState(() {
                            _cities.remove(city);
                          });
                        },
                      ),
                    )
                    .toList(),
              ),

            const SizedBox(height: 16),
            if (state.isLoading) const CircularProgressIndicator(),

            if (state.error != null)
              Text(state.error!, style: const TextStyle(color: Colors.red)),

            const SizedBox(height: 10),

            // Results
            if (state.destinations.isNotEmpty)
              Expanded(
                child: ListView(
                  children: [
                    if (state.recommended != null)
                      _RecommendedCard(destination: state.recommended!),

                    const SizedBox(height: 10),

                    ...state.destinations.map(
                      (d) => _DestinationCard(destination: d),
                    ),
                  ],
                ),
              ),

            if (state.destinations.isEmpty)
              Expanded(
                child: Center(
                  child: Text("Let's start looking for a place for your trip"),
                ),
              ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _fetchWeather,
                child: const Text("Check Best Destination"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  final DestinationWeather destination;

  const _RecommendedCard({required this.destination});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green.shade100,
      elevation: 3,
      child: ListTile(
        leading: const Icon(Icons.star, color: Colors.green),
        title: Text(
          "Recommended: ${destination.city}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "${destination.temperature}°C • ${destination.condition}",
        ),
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final DestinationWeather destination;

  const _DestinationCard({required this.destination});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        title: Text(destination.city),
        subtitle: Text(
          "Temp: ${destination.temperature}°C\n"
          "Rain: ${destination.rainChance}%\n"
          "Humidity: ${destination.humidity}%\n"
          "Condition: ${destination.condition}",
        ),
      ),
    );
  }
}
