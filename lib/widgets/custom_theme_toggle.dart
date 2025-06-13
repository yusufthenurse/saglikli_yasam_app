import 'package:flutter/material.dart';

class CustomThemeToggle extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggle;

  const CustomThemeToggle({
    Key? key,
    required this.isDarkMode,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onToggle,
      icon: Icon(
        isDarkMode ? Icons.wb_sunny : Icons.nightlight_round,
        color: isDarkMode ? Colors.white : Colors.black,
      ),
      tooltip: isDarkMode ? 'Aydınlık Mod' : 'Karanlık Mod',
    );
  }
}
