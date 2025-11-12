import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _controller = TextEditingController();
  final _service = WeatherService();

  Map<String, dynamic>? _weather;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _controller.text = 'Querétaro';
    _search();
  }

  void _search() async {
    final city = _controller.text.trim();
    if (city.isEmpty) {
      setState(() => _error = 'Ingresa una ciudad válida');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _weather = null;
    });

    try {
      final data = await _service.fetchWeather(city);
      setState(() => _weather = data);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clima')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Ciudad'),
              onSubmitted: (_) => _search(),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _search, child: const Text('Buscar')),
            const SizedBox(height: 20),
            if (_loading)
              const CircularProgressIndicator()
            else if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red))
            else if (_weather != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ciudad: ${_weather!['name']}'),
                  Text('Temperatura: ${_weather!['main']['temp']}°C'),
                  Text(
                    'Descripción: ${_weather!['weather'][0]['description']}',
                  ),
                  Text('Humedad: ${_weather!['main']['humidity']}%'),
                  Text('Viento: ${_weather!['wind']['speed']} m/s'),
                ],
              )
            else
              const Text('Sin datos aún.'),
          ],
        ),
      ),
    );
  }
}
