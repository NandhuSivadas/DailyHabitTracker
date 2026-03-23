import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/models/habit.dart';

void main() {
  group('Habit Model Logic', () {
    test('calculate current streak correctly', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final yesterday = today.subtract(const Duration(days: 1));
      final dayBeforeYesterday = today.subtract(const Duration(days: 2));

      final habit = Habit(
        id: '1',
        name: 'Exercise',
        completedDates: {today, yesterday, dayBeforeYesterday},
        createdAt: DateTime.now(),
      );

      expect(habit.currentStreak, 3);
      expect(habit.isCompletedToday, true);
    });

    test('calculate streak correctly when not completed today', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final yesterday = today.subtract(const Duration(days: 1));
      final dayBeforeYesterday = today.subtract(const Duration(days: 2));

      final habit = Habit(
        id: '1',
        name: 'Read',
        completedDates: {yesterday, dayBeforeYesterday},
        createdAt: DateTime.now(),
      );

      expect(habit.currentStreak, 2);
      expect(habit.isCompletedToday, false);
    });

    test('calculate weekly completion rate correctly', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      final habit = Habit(
        id: '1',
        name: 'Water',
        completedDates: {
          today,
          today.subtract(const Duration(days: 1)),
          today.subtract(const Duration(days: 3)),
        },
        createdAt: DateTime.now(),
      );

      // 3 completions out of 7 days = (3/7)*100 = 42.857...
      expect(habit.weeklyCompletionRate, closeTo(42.85, 0.01));
    });
  });
}
