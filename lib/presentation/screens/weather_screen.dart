import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/bloc/weather_bloc.dart';
import 'package:weather_app/presentation/widgets/additional_info_card.dart';
import 'package:weather_app/presentation/widgets/header.dart';
import 'package:weather_app/presentation/widgets/hero_banner.dart';
import 'package:weather_app/presentation/widgets/section_title.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  @override
  void initState(){
    super.initState();
    context.read<WeatherBloc>().add(WeatherFetched());
  }
  void updateWeatherData(){
    setState(() {
      context.read<WeatherBloc>().add(WeatherFetched());
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(updateWeatherData: updateWeatherData),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if(state is WeatherFailure){
            return Center(child: Text(state.error),);
          }
          if(state is! WeatherSuccess){
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }
          // if(snapshot.connectionState == ConnectionState.waiting){
          //   return const Center(child: CircularProgressIndicator.adaptive());
          // }
          // if(snapshot.hasError){
          //   return Center(child: Text(snapshot.error.toString()));
          // }
          final data = state.weatherModel;
          final currentTemp = data.currentTemp;
          final currentSky = data.currentSky;
          final currentPressure = data.currentPressure;
          final currentWindspeed = data.currentWindspeed;
          final currentHumidity = data.currentHumidity;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                HeroBanner(temp: currentTemp, sky: currentSky.toString(),),
                const SizedBox(height: 20),
                const SectionTitle(title: 'Hourly Forecast'),
                const SizedBox(height: 20),
                // SizedBox(
                //   height: 140,
                //   child: ListView.builder(
                //     scrollDirection: Axis.horizontal,
                //     itemCount: 5,
                //     itemBuilder: (context, index){
                //       final date = DateTime.parse(data['list'][index + 1]['dt_txt']);
                //       return ForecastCard(
                //               icon: data['list'][index + 1]['weather'][0]['main'] == "Clouds" || data['list'][index + 1]['weather'][0]['main'] == "Rain" ? Icons.cloud: Icons.sunny, 
                //               temperature: data['list'][index + 1]['main']['temp'].toString(),
                //               time: DateFormat.j().format(date)
                //           );
                //     }
                //   ),
                // ),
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
