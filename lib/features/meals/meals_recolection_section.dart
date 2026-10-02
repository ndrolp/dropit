import 'package:drift/drift.dart' as drift;
import 'package:dropit/core/components/custom_time_field.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dropit/l10n/app_localizations.dart';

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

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
          l10n.mealsTitle,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          l10n.mealsDescription,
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
                  label: switch (entry.key) {
                    'Desayuno' => l10n.breakfast,
                    'Media mañana' => l10n.midMorning,
                    'Almuerzo' => l10n.lunch,
                    'Merienda' => l10n.afternoonSnack,
                    'Cena' => l10n.dinner,
                    _ => entry.key,
                  },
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
              : Text(l10n.continueLabel),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
