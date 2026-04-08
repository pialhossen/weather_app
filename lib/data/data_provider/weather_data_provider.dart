import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app/config/constent.dart';

class WeatherDataProvider {
  Future<String> getCurrentWeather(String city, String country) async {
    try {
      final res = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$city,$country&APPID=$openWeatherAPIKey",
        ),
      );
      return res.body;
    } catch (e) {
      throw e.toString();
    }
  }
}