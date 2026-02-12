import 'package:flutter/material.dart';
import 'package:weather_app/screens/weather_screen.dart';

void main(){
  runApp(const App());
}

class App extends StatelessWidget{
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: WeatherScreen(),
    );
  }
}