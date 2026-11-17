import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  test('shows the Advice text, not its stored key', () {
    expect(
      planNotificationBody(l10n, PlannerAdvice.afterMeal),
      l10n.plannerAfterMeal,
    );
  });

  test('falls back to the generic text without Advice', () {
    expect(planNotificationBody(l10n, null), l10n.notificationPlanBody);
    expect(
      planNotificationBody(l10n, 'planner.mealBuffer'),
      l10n.notificationPlanBody,
    );
  });
}
