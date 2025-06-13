class HabitModel {
  final String name;
  final DateTime? startDate;
  final List<String> tips;

  HabitModel({
    required this.name,
    this.startDate,
    required this.tips,
  });

  HabitModel copyWith({
    String? name,
    DateTime? startDate,
    List<String>? tips,
  }) {
    return HabitModel(
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      tips: tips ?? this.tips,
    );
  }

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      name: json['name'],
      startDate: json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
      tips: List<String>.from(json['tips'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'startDate': startDate?.toIso8601String(),
      'tips': tips,
    };
  }

  Duration get elapsedTime {
    if (startDate == null) return Duration.zero;
    return DateTime.now().difference(startDate!);
  }

  String get progressMessage {
    final days = elapsedTime.inDays;
    if (days < 1) return "Yeni başlıyorsunuz, devam edin!";
    if (days < 3) return "İlk günler zordur, pes etmeyin!";
    if (days < 7) return "1 haftaya yaklaşıyorsunuz, harika!";
    if (days < 14) return "2 hafta yakın, vücudunuz iyileşiyor!";
    if (days < 30) return "1 aya yaklaşıyorsunuz, mükemmel!";
    if (days < 60) return "2. aydayız, sağlık kazanılıyor!";
    if (days < 90) return "3. ayı da geçiyorsun, gurur duy!";
    return "Muhteşemsiniz! Bu alışkanlığı yendiniz!";
  }

  String get formattedElapsedTime {
    final duration = elapsedTime;
    final days = duration.inDays;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;
    return '${days}g ${hours}s ${minutes}d ${seconds}sn';
  }
}
