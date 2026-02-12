import 'package:flutter/material.dart';
import 'dart:ui';

class HeroBanner extends StatelessWidget {
  final double temp;
  final String sky;
  const HeroBanner({
    super.key,
    required this.temp,
    required this.sky
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 7,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    '$temp K',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Icon(sky == "Clouds" || sky == "Rain" ? Icons.cloud: Icons.sunny, size: 64),
                  SizedBox(height: 16),
                  Text(sky, style: TextStyle(fontSize: 20)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
