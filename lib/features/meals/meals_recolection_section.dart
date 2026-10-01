import 'package:drift/drift.dart' as drift;
import 'package:dropit/core/components/custom_time_field.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/meal_schedule.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MealsRecollectionSection extends ConsumerStatefulWidget {
  final VoidCallback onNextPressed;

  const MealsRecollectionSection({super.key, required this.onNextPressed});

  @override
  ConsumerState<MealsRecollectionSection> createState() =>
      _MealsRecollectionSectionState();
}

class _MealsRecollectionSectionState
    extends ConsumerState<MealsRecollectionSection> {
  final Map<String, TimeOfDay?> _mealTimes = {
    'Desayuno': null,
    'Media mañana': null,
    'Almuerzo': null,
    'Merienda': null,
    'Cena': null,
  };

  bool _saving = false;

  Future<void> _saveMeals() async {
    if (_saving) return;

    // Solo guardamos las comidas para las que se ha seleccionado una hora.
    final selectedMeals = _mealTimes.entries
        .where((entry) => entry.value != null)
        .toList();

    if (selectedMeals.isEmpty) return;

    setState(() {
      _saving = true;
    });

    try {
      final db = ref.read(databaseProvider);

      for (final entry in selectedMeals) {
        final meal = entry.key;
        final time = entry.value!;
        final double timeAsFloat = time.hour + (time.minute / 60.0);
        await db.mealScheduleDao.insertMealSchedule(
          MealScheduleCompanion.insert(
            type: drift.Value(meal),
            time: drift.Value(timeAsFloat),
          ),
        );
      }

      widget.onNextPressed();
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: theme.colorScheme.tertiaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.restaurant_outlined,
              color: theme.colorScheme.onTertiaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '¿Cuándo sueles comer?',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          'Indica aproximadamente a qué hora haces cada comida.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),

        const SizedBox(height: 20),

        Expanded(
          child: ListView(
            children: _mealTimes.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: CustomTimeField(
                  label: entry.key,
                  selectedTime: entry.value,
                  onChanged: (time) {
                    setState(() {
                      _mealTimes[entry.key] = time;
                    });
                  },
                ),
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 16),

        FilledButton(
          onPressed: _saving ? null : _saveMeals,
          child: _saving
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Continuar'),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
