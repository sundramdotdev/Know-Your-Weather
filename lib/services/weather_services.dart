import 'package:know_your_weather/models/weather_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class WeatherServices {
  final String apikey = 'cde4fe8f20f44e698da64900252212';


  Future<Weather> featchWeather(String cityName) async {
    final url = Uri.parse('https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apikey');
    
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}