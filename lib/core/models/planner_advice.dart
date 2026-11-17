import 'package:dropit/l10n/app_localizations.dart';

/// Advice keys stored on Planned cigarettes, and their localized text.
class PlannerAdvice {
  PlannerAdvice._();

  static const highCraving = 'planner.highCraving';
  static const usualSmokingTime = 'planner.usualSmokingTime';
  static const afterMeal = 'planner.afterMeal';

  static const _keyPrefix = 'planner.';

  /// Localizes a Planned cigarette's stored Advice (its `notes` column,
  /// docs/adr/0002). Retired Advice keys (e.g. the former meal-buffer and
  /// before-meal Advice) render as nothing rather than as raw keys.
  static String localize(AppLocalizations l10n, String? advice) {
    if (advice == null || advice.trim().isEmpty) {
      return '';
    }
    return advice
        .split('\n')
        .map(
          (line) => switch (line) {
            highCraving => l10n.plannerHighCraving,
            usualSmokingTime => l10n.plannerUsualSmokingTime,
            afterMeal => l10n.plannerAfterMeal,
            _ when line.startsWith(_keyPrefix) => '',
            _ => line,
          },
        )
        .where((line) => line.trim().isNotEmpty)
        .join('\n');
  }
}
