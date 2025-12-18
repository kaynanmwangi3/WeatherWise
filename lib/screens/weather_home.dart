import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
  final TextEditingController _controller = TextEditingController();
  final WeatherService _weatherService = WeatherService();

  Weather? _weather;
  String? _error;
  bool _isLoading = false;

  Future<void> _getWeather() async {
  if (_controller.text.trim().isEmpty) {
    setState(() {
      _error = "Please enter a city name";
      _weather = null;
    });
    return;
  }

  setState(() {
    _isLoading = true;
    _error = null;
  });

  try {
    final weather =
        await _weatherService.fetchWeather(_controller.text.trim());

    setState(() {
      _weather = weather;
    });
  } catch (e) {
    setState(() {
      _error = "City not found or network error";
      _weather = null;
    });
  } finally {
    setState(() {
      _isLoading = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter city",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _getWeather,
              child: const Text("Get Weather"),
            ),
            const SizedBox(height: 20),

            Column(
              children: [
                if (_isLoading) const CircularProgressIndicator(),

                if (_weather != null) ...[
                  const SizedBox(height: 20),
                  Text(
                    _weather!.city,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  Image.network(
                    "https://openweathermap.org/img/wn/${_weather!.icon}@2x.png",
                  ),
                  Text(
                    "${_weather!.temperature} °C",
                    style: const TextStyle(fontSize: 22),
                  ),
                  Text(
                    _weather!.description,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ],
            ),


            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}
