import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 10, 1, 10);

  PlanedCigarreteData cigarette({
    required DateTime plannedTime,
    required CigarreteStatus status,
  }) {
    return PlanedCigarreteData(
      id: 1,
      planId: 1,
      planedTime: plannedTime,
      status: status,
    );
  }

  test('schedules only future pending planned cigarettes', () {
    expect(
      shouldSchedulePlanNotification(
        cigarette(
          plannedTime: now.add(const Duration(minutes: 30)),
          status: CigarreteStatus.planed,
        ),
        now,
      ),
      isTrue,
    );
    expect(
      shouldSchedulePlanNotification(
        cigarette(
          plannedTime: now.subtract(const Duration(minutes: 1)),
          status: CigarreteStatus.planed,
        ),
        now,
      ),
      isFalse,
    );
    expect(
      shouldSchedulePlanNotification(
        cigarette(
          plannedTime: now.add(const Duration(minutes: 30)),
          status: CigarreteStatus.smoked,
        ),
        now,
      ),
      isFalse,
    );
  });
}
