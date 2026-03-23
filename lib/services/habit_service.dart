import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit.dart';

class HabitService {
  static const String _key = 'habits';

  Future<List<Habit>> getHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final String? habitsJson = prefs.getString(_key);
    if (habitsJson == null) return [];

    final List<dynamic> habitsList = json.decode(habitsJson);
    return habitsList.map((e) => Habit.fromMap(e)).toList();
  }

  Future<void> saveHabits(List<Habit> habits) async {
    final prefs = await SharedPreferences.getInstance();
    final String habitsJson = json.encode(habits.map((e) => e.toMap()).toList());
    await prefs.setString(_key, habitsJson);
  }

  Future<void> addHabit(Habit habit) async {
    final habits = await getHabits();
    habits.add(habit);
    await saveHabits(habits);
  }

  Future<void> toggleHabitCompletion(String id, DateTime date) async {
    final habits = await getHabits();
    final index = habits.indexWhere((h) => h.id == id);
    if (index != -1) {
      final habit = habits[index];
      final dateOnly = DateTime(date.year, date.month, date.day);
      
      final updatedDates = Set<DateTime>.from(habit.completedDates);
      if (updatedDates.contains(dateOnly)) {
        updatedDates.remove(dateOnly);
      } else {
        updatedDates.add(dateOnly);
      }

      habits[index] = habit.copyWith(completedDates: updatedDates);
      await saveHabits(habits);
    }
  }

  Future<void> deleteHabit(String id) async {
    final habits = await getHabits();
    habits.removeWhere((h) => h.id == id);
    await saveHabits(habits);
  }
}
