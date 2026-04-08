// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class WeatherModel {
  final double currentTemp;
  final double currentSky;
  final double currentPressure;
  final double currentWindspeed;
  final double currentHumidity;
  WeatherModel({
    required this.currentTemp,
    required this.currentSky,
    required this.currentPressure,
    required this.currentWindspeed,
    required this.currentHumidity,
  });

  WeatherModel copyWith({
    double? currentTemp,
    double? currentSky,
    double? currentPressure,
    double? currentWindspeed,
    double? currentHumidity,
  }) {
    return WeatherModel(
      currentTemp: currentTemp ?? this.currentTemp,
      currentSky: currentSky ?? this.currentSky,
      currentPressure: currentPressure ?? this.currentPressure,
      currentWindspeed: currentWindspeed ?? this.currentWindspeed,
      currentHumidity: currentHumidity ?? this.currentHumidity,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentTemp': currentTemp,
      'currentSky': currentSky,
      'currentPressure': currentPressure,
      'currentWindspeed': currentWindspeed,
      'currentHumidity': currentHumidity,
    };
  }

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
    final currentWeatherData = map['list'][0];
    // final currentTemp = currentWeatherData['main']['temp'];
    // final currentSky = currentWeatherData['weather'][0]['main'];
    // final currentPressure = currentWeatherData['main']['pressure'];
    // final currentWindspeed = currentWeatherData['wind']['speed'];
    // final currentHumidity = currentWeatherData['main']['humidity'];
    return WeatherModel(
      currentTemp: currentWeatherData['main']['temp'],
      currentSky: currentWeatherData['weather'][0]['main'],
      currentPressure: currentWeatherData['main']['pressure'],
      currentWindspeed: currentWeatherData['wind']['speed'],
      currentHumidity: currentWeatherData['main']['humidity'],
    );
  }

  String toJson() => json.encode(toMap());

  factory WeatherModel.fromJson(String source) => WeatherModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'WeatherModel(currentTemp: $currentTemp, currentSky: $currentSky, currentPressure: $currentPressure, currentWindspeed: $currentWindspeed, currentHumidity: $currentHumidity)';
  }

  @override
  bool operator ==(covariant WeatherModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.currentTemp == currentTemp &&
      other.currentSky == currentSky &&
      other.currentPressure == currentPressure &&
      other.currentWindspeed == currentWindspeed &&
      other.currentHumidity == currentHumidity;
  }

  @override
  int get hashCode {
    return currentTemp.hashCode ^
      currentSky.hashCode ^
      currentPressure.hashCode ^
      currentWindspeed.hashCode ^
      currentHumidity.hashCode;
  }
}
