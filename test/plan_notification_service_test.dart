import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 10, 1, 10);

  PlannedCigaretteData cigarette({
    required DateTime plannedTime,
    required CigaretteStatus status,
  }) {
    return PlannedCigaretteData(
      id: 1,
      planId: 1,
      plannedTime: plannedTime,
      status: status,
    );
  }

  test('schedules only future pending planned cigarettes', () {
    expect(
      shouldSchedulePlanNotification(
        cigarette(
          plannedTime: now.add(const Duration(minutes: 30)),
          status: CigaretteStatus.scheduled,
        ),
        now,
      ),
      isTrue,
    );
    expect(
      shouldSchedulePlanNotification(
        cigarette(
          plannedTime: now.subtract(const Duration(minutes: 1)),
          status: CigaretteStatus.scheduled,
        ),
        now,
      ),
      isFalse,
    );
    expect(
      shouldSchedulePlanNotification(
        cigarette(
          plannedTime: now.add(const Duration(minutes: 30)),
          status: CigaretteStatus.smoked,
        ),
        now,
      ),
      isFalse,
    );
  });
}
