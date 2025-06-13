import 'package:flutter/material.dart';

class TipsScreen extends StatelessWidget {
  final String habitName;
  final List<String> tips;
  final bool isDarkMode;
  final VoidCallback onBack;

  const TipsScreen({
    Key? key,
    required this.habitName,
    required this.tips,
    required this.isDarkMode,
    required this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          "$habitName İpuçları",
          style: TextStyle(color: textColor),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onBack,
          color: textColor,
        ),
        backgroundColor: bgColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.separated(
          itemCount: tips.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey[900] : Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(16),
              child: Text(
                "${index + 1}. ${tips[index]}",
                style: TextStyle(fontSize: 16, color: textColor),
              ),
            );
          },
        ),
      ),
    );
  }
}
