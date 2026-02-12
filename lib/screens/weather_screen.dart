import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/components/additional_info_card.dart';
import 'package:weather_app/components/forecast_card.dart';
import 'package:weather_app/components/header.dart';
import 'package:weather_app/components/hero_banner.dart';
import 'package:weather_app/components/section_title.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/config/constent.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<Map<String, dynamic>> weather; 
  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      String city = "Rajshahi";
      String country = "bd";
      final res = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$city,$country&APPID=$openWeatherAPIKey",
        ),
      );
      final data = jsonDecode(res.body);
      if (data['cod'] != '200') {
        throw 'An unexoected error occurred';
      }
      return data;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  void initState(){
    super.initState();
    weather = getCurrentWeather();
  }
  void updateWeatherData(){
    setState(() {
      weather = getCurrentWeather();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(updateWeatherData: updateWeatherData),
      body: FutureBuilder(
        future: weather,
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator.adaptive());
          }
          if(snapshot.hasError){
            return Center(child: Text(snapshot.error.toString()));
          }
          final data = snapshot.data!;
          final currentWeatherData = data['list'][0];
          final currentTemp = currentWeatherData['main']['temp'];
          final currentSky = currentWeatherData['weather'][0]['main'];
          final currentPressure = currentWeatherData['main']['pressure'];
          final currentWindspeed = currentWeatherData['wind']['speed'];
          final currentHumidity = currentWeatherData['main']['humidity'];
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                HeroBanner(temp: currentTemp, sky: currentSky,),
                const SizedBox(height: 20),
                const SectionTitle(title: 'Hourly Forecast'),
                const SizedBox(height: 20),
                SizedBox(
                  height: 140,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index){
                      final date = DateTime.parse(data['list'][index + 1]['dt_txt']);
                      return ForecastCard(
                              icon: data['list'][index + 1]['weather'][0]['main'] == "Clouds" || data['list'][index + 1]['weather'][0]['main'] == "Rain" ? Icons.cloud: Icons.sunny, 
                              temperature: data['list'][index + 1]['main']['temp'].toString(),
                              time: DateFormat.j().format(date)
                          );
                    }
                  ),
                ),
                const SizedBox(height: 20),
                const SectionTitle(title: 'Additional Information'),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AdditionalInfoCard(
                      icon: Icons.water_drop,
                      label: 'Humidity',
                      value: currentHumidity.toString(),
                    ),
                    AdditionalInfoCard(
                      icon: Icons.air,
                      label: 'Wind Speed',
                      value: currentWindspeed.toString(),
                    ),
                    AdditionalInfoCard(
                      icon: Icons.speed_rounded,
                      label: 'Pressure',
                      value: currentPressure.toString(),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
