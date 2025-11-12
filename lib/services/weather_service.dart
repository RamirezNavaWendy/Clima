import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherService {
  final String _baseUrl = 'api.openweathermap.org';
  final String _path = '/data/2.5/weather';
  final String _apiKey = dotenv.env['API_KEY'] ?? '';

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    final uri = Uri.https(_baseUrl, _path, {
      'q': city,
      'appid': _apiKey,
      'units': 'metric',
    });

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Error ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error al conectar: $e');
    }
  }
}
