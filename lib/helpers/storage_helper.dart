// lib/helpers/storage_helper.dart

import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class StorageHelper {
  static Future<String> _getFilePath(String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    return '${directory.path}/$fileName.json';
  }

  static Future<void> saveHabitData(String fileName, Map<String, dynamic> data) async {
    try {
      final path = await _getFilePath(fileName);
      final file = File(path);
      await file.writeAsString(jsonEncode(data));
    } catch (e) {
      print("Hata - Veri kaydedilemedi: $e");
    }
  }

  static Future<Map<String, dynamic>?> loadHabitData(String fileName) async {
    try {
      final path = await _getFilePath(fileName);
      final file = File(path);

      if (await file.exists()) {
        final contents = await file.readAsString();
        return jsonDecode(contents);
      }
    } catch (e) {
      print("Hata - Veri okunamadı: $e");
    }
    return null;
  }

  static Future<void> deleteHabitData(String fileName) async {
    try {
      final path = await _getFilePath(fileName);
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      print("Hata - Veri silinemedi: $e");
    }
  }

  static Future<void> clearAllData() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final files = directory.listSync();
      for (var file in files) {
        if (file is File && file.path.endsWith('.json')) {
          await file.delete();
        }
      }
    } catch (e) {
      print("Hata - Tüm veriler silinemedi: $e");
    }
  }
}
