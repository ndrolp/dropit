import 'package:dropit/l10n/app_localizations.dart';

/// Advice keys stored on Planned cigarettes, and their localized text.
class PlannerAdvice {
  PlannerAdvice._();

  static const highCraving = 'planner.highCraving';
  static const usualSmokingTime = 'planner.usualSmokingTime';
  static const afterMeal = 'planner.afterMeal';

  static const _keyPrefix = 'planner.';

  /// Localizes stored notes. Retired Advice keys (e.g. the former meal-buffer
  /// and before-meal Advice) render as nothing rather than as raw keys.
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
            _ when note.startsWith(_keyPrefix) => '',
            _ => note,
          },
        )
        .where((note) => note.trim().isNotEmpty)
        .join('\n');
  }
}
