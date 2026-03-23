import 'dart:convert';

class Habit {
  final String id;
  final String name;
  final Set<DateTime> completedDates;
  final DateTime createdAt;

  Habit({
    required this.id,
    required this.name,
    required this.completedDates,
    required this.createdAt,
  });

  bool get isCompletedToday {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return completedDates.contains(today);
  }

  int get currentStreak {
    if (completedDates.isEmpty) return 0;
    
    int streak = 0;
    DateTime dateToCheck = DateTime.now();
    dateToCheck = DateTime(dateToCheck.year, dateToCheck.month, dateToCheck.day);

    // If not completed today, check from yesterday
    if (!completedDates.contains(dateToCheck)) {
      dateToCheck = dateToCheck.subtract(const Duration(days: 1));
    }

    while (completedDates.contains(dateToCheck)) {
      streak++;
      dateToCheck = dateToCheck.subtract(const Duration(days: 1));
    }

    return streak;
  }

  double get weeklyCompletionRate {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    int count = 0;

    for (int i = 0; i < 7; i++) {
      final checkDate = today.subtract(Duration(days: i));
      if (completedDates.contains(checkDate)) {
        count++;
      }
    }

    return (count / 7) * 100;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'completedDates': completedDates.map((e) => e.toIso8601String()).toList(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Habit.fromMap(Map<String, dynamic> map) {
    return Habit(
      id: map['id'],
      name: map['name'],
      completedDates: (map['completedDates'] as List)
          .map((e) => DateTime.parse(e))
          .toSet(),
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  String toJson() => json.encode(toMap());

  factory Habit.fromJson(String source) => Habit.fromMap(json.decode(source));

  Habit copyWith({
    String? id,
    String? name,
    Set<DateTime>? completedDates,
    DateTime? createdAt,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      completedDates: completedDates ?? this.completedDates,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
