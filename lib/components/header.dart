import "package:flutter/material.dart";

class Header extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback updateWeatherData;
  const Header({
    super.key,
    required this.updateWeatherData
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'Weather App',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: updateWeatherData,
          icon: Icon(Icons.refresh),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
