// lib/screens/habit_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:healthy_life/models/habit_model.dart';
import 'package:healthy_life/utils/theme.dart';
import 'package:healthy_life/helpers/storage_helper.dart';

class HabitDetailScreen extends StatefulWidget {
  final String habitName;
  final bool isDarkMode;

  const HabitDetailScreen({
    Key? key,
    required this.habitName,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  State<HabitDetailScreen> createState() => _HabitDetailScreenState();
}

class _HabitDetailScreenState extends State<HabitDetailScreen> {
  int? _startTimestamp;

  @override
  void initState() {
    super.initState();
    _loadHabit();
  }

  void _loadHabit() async {
    final data = await StorageHelper.loadHabitData(widget.habitName);
    if (data != null) {
      final habit = HabitModel.fromJson(data);
      setState(() {
        _startTimestamp = habit.startTimestamp;
      });
    }
  }

  void _startOrResetHabit() async {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final model = HabitModel(habitName: widget.habitName, startTimestamp: now);
    await StorageHelper.saveHabitData(widget.habitName, model.toJson());
    setState(() {
      _startTimestamp = now;
    });
    Navigator.pop(context, model);
  }

  String _formatElapsedTime(int seconds) {
    final days = seconds ~/ (60 * 60 * 24);
    final hours = (seconds ~/ 3600) % 24;
    final minutes = (seconds ~/ 60) % 60;
    final secs = seconds % 60;
    return '${days}g ${hours}s ${minutes}d ${secs}sn';
  }

  String _getMotivationMessage(int seconds) {
    final days = seconds ~/ (60 * 60 * 24);
    if (days < 1) return "Yeni başlıyorsunuz!";
    if (days < 3) return "2. gün geldi bile, alışkanlık kırılıyor!";
    if (days < 7) return "Harikasınız, haftayı tamamlayın!";
    if (days < 14) return "İlk 2 hafta çok önemli!";
    if (days < 30) return "1 ay hedefinize çok yakın!";
    return "Müthişsiniz! Devam et!";
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final elapsed = _startTimestamp != null ? now - _startTimestamp! : 0;

    return Scaffold(
      backgroundColor: widget.isDarkMode ? darkBackground : lightBackground,
      appBar: AppBar(
        backgroundColor: widget.isDarkMode ? darkPrimary : primaryColor,
        title: Text(widget.habitName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              _startTimestamp != null ? _formatElapsedTime(elapsed) : "Henüz başlamadınız",
              style: TextStyle(
                fontSize: 20,
                color: widget.isDarkMode ? lightText : darkText,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _startTimestamp != null ? _getMotivationMessage(elapsed) : "Alışkanlığı başlatmak için düğmeye dokunun",
              style: TextStyle(
                fontSize: 16,
                color: widget.isDarkMode ? lightText : darkText,
              ),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: _startOrResetHabit,
              child: Text(_startTimestamp == null ? 'Başla' : 'Sıfırla'),
            ),
          ],
        ),
      ),
    );
  }
}
