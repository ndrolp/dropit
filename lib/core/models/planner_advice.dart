import 'package:dropit/l10n/app_localizations.dart';

class PlannerAdvice {
  PlannerAdvice._();

  static const highCraving = 'planner.highCraving';
  static const usualSmokingTime = 'planner.usualSmokingTime';
  static const afterMeal = 'planner.afterMeal';
  static const beforeMeal = 'planner.beforeMeal';
  static const mealBuffer = 'planner.mealBuffer';

  static String localize(AppLocalizations l10n, String? notes) {
    if (notes == null || notes.trim().isEmpty) {
      return '';
    }
    return notes
        .split('\n')
        .map(
          (note) => switch (note) {
            highCraving => l10n.plannerHighCraving,
            usualSmokingTime => l10n.plannerUsualSmokingTime,
            afterMeal => l10n.plannerAfterMeal,
            beforeMeal => l10n.plannerBeforeMeal,
            mealBuffer => l10n.plannerMealBuffer,
            _ => note,
          },
        )
        .join('\n');
  }
}
