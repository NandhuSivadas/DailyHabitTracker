import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/habit.dart';
import '../services/habit_service.dart';
import 'package:uuid/uuid.dart';

class AddHabitScreen extends StatefulWidget {
  final HabitService habitService;

  const AddHabitScreen({super.key, required this.habitService});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final List<Map<String, dynamic>> _presets = [
    {'name': 'Drink Water', 'icon': Icons.water_drop_rounded, 'color': Colors.blue},
    {'name': 'Exercise', 'icon': Icons.fitness_center_rounded, 'color': Colors.orange},
    {'name': 'Read Book', 'icon': Icons.menu_book_rounded, 'color': Colors.green},
    {'name': 'Meditation', 'icon': Icons.self_improvement_rounded, 'color': Colors.purple},
    {'name': 'Walk 5km', 'icon': Icons.directions_walk_rounded, 'color': Colors.indigo},
    {'name': 'Sleep 8h', 'icon': Icons.bedtime_rounded, 'color': Colors.blueGrey},
  ];

  void _saveHabit([String? name]) async {
    final habitName = name ?? _nameController.text.trim();
    if (habitName.isNotEmpty) {
      final newHabit = Habit(
        id: const Uuid().v4(),
        name: habitName,
        completedDates: {},
        createdAt: DateTime.now(),
      );

      await widget.habitService.addHabit(newHabit);
      if (mounted) {
        Navigator.pop(context, true);
      }
    } else if (_formKey.currentState!.validate()) {
      // Logic for form validation if name is empty and form is used instead
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('New Habit', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Define Your Goal',
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Small habits lead to big results. Start tracking today.',
                style: TextStyle(color: Colors.grey[500], fontSize: 14),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _nameController,
                style: const TextStyle(fontSize: 18),
                decoration: InputDecoration(
                  labelText: 'Habit Name',
                  labelStyle: const TextStyle(color: Color(0xFF6366F1)),
                  hintText: 'e.g. Daily Coding',
                  filled: true,
                  fillColor: const Color(0xFFF1F5F9),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.edit_note_rounded, color: Color(0xFF6366F1)),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a habit name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              Text(
                'Quick Presets',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.2,
                ),
                itemCount: _presets.length,
                itemBuilder: (context, index) {
                  final preset = _presets[index];
                  return InkWell(
                    onTap: () => _saveHabit(preset['name']),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: (preset['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: (preset['color'] as Color).withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(preset['icon'], color: preset['color']),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              preset['name'],
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: (preset['color'] as Color).withOpacity(0.8),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () => _saveHabit(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Start This Habit',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
