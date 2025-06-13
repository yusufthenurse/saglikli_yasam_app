// lib/screens/main_screen.dart

import 'package:flutter/material.dart';
import 'package:healthy_life/models/habit_model.dart';
import 'package:healthy_life/widgets/habit_card.dart';
import 'package:healthy_life/widgets/custom_theme_toggle.dart';
import 'package:healthy_life/screens/habit_detail_screen.dart';
import 'package:healthy_life/screens/tips_screen.dart';
import 'package:healthy_life/utils/theme.dart';
import 'package:healthy_life/helpers/storage_helper.dart';

class MainScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const MainScreen({Key? key, required this.isDarkMode, required this.onThemeChanged})
      : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final Map<String, List<String>> habits = {
    'Alkol Tüketme': [
      'Alkol yerine sağlıklı içecekler tüketin.',
      'Sosyal ortamlarda alkolsüz içecekler sipariş edin.',
      'Alkolün karaciğerinize zarar verdiğini unutmayın.',
    ],
    'Sigara': [
      'Sigara yerine sakız çiğneyin.',
      'Sigara içmek istediğinizde derin nefes alın.',
      'Sigaranın akciğerlere verdiği zararı unutmayın.',
    ],
    'Zararlı Beslenme': [
      'Sağlıklı atıştırmalıklar hazırlayın.',
      'Yemeklerinizi evde pişirin.',
      'Yavaş yemek yiyin, her lokmayı çiğneyin.',
    ],
  };

  Map<String, HabitModel> habitStates = {};

  @override
  void initState() {
    super.initState();
    _loadHabitStates();
  }

  Future<void> _loadHabitStates() async {
    for (var habit in habits.keys) {
      final data = await StorageHelper.loadHabitData(habit);
      if (data != null) {
        habitStates[habit] = HabitModel.fromJson(data);
      }
    }
    setState(() {});
  }

  String formatElapsedTime(int seconds) {
    final days = seconds ~/ (60 * 60 * 24);
    final hours = (seconds ~/ 3600) % 24;
    final minutes = (seconds ~/ 60) % 60;
    final secs = seconds % 60;
    return '${days}g ${hours}s ${minutes}d ${secs}sn';
  }

  String getMotivationMessage(int seconds) {
    final days = seconds ~/ (60 * 60 * 24);
    if (days < 1) return "Yeni başlıyorsunuz, devam edin!";
    if (days < 3) return "İlk günler zordur, pes etmeyin!";
    if (days < 7) return "1 haftaya yaklaşıyorsunuz!";
    if (days < 14) return "Harika gidiyorsunuz, devam!";
    if (days < 30) return "1 ay çok yakın!";
    if (days < 60) return "2. ay! Kararlılığınız takdire şayan!";
    if (days < 90) return "3. aya yaklaşırken vücudunuz yenileniyor!";
    return "Muhteşemsiniz! Disiplinin gücünü gösterdiniz!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkMode ? darkBackground : lightBackground,
      appBar: AppBar(
        backgroundColor: widget.isDarkMode ? darkPrimary : primaryColor,
        title: const Text('Sağlıklı Yaşam Uygulaması'),
        actions: [
          CustomThemeToggle(
            isDarkMode: widget.isDarkMode,
            onToggle: widget.onThemeChanged,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12.0),
        children: habits.entries.map((entry) {
          final habitName = entry.key;
          final tips = entry.value;
          final habitData = habitStates[habitName];
          final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
          final start = habitData?.startTimestamp ?? 0;
          final elapsed = start > 0 ? now - start : 0;

          return HabitCard(
            habitName: habitName,
            timeText: start > 0 ? formatElapsedTime(elapsed) : "Henüz başlamadınız",
            progressText: start > 0 ? getMotivationMessage(elapsed) : "Başlamak için detay butonuna dokunun",
            isDarkMode: widget.isDarkMode,
            onDetailTap: () async {
              final updated = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HabitDetailScreen(habitName: habitName, isDarkMode: widget.isDarkMode),
                ),
              );
              if (updated != null && updated is HabitModel) {
                habitStates[habitName] = updated;
                setState(() {});
              }
            },
            onTipsTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TipsScreen(
                    habitName: habitName,
                    tips: tips,
                    isDarkMode: widget.isDarkMode,
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
