import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/statistic/records_achievements.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('unlocks skip, smoke-free, and craving achievements from history', () {
    final start = DateTime(2026, 9, 23);
    final plans = List.generate(
      10,
      (index) => DailyPlanData(
        id: index + 1,
        date: start.add(Duration(days: index)),
        status: Status.completed,
        targetCigarettes: 1,
      ),
    );
    final plannedCigarettes = List.generate(
      10,
      (index) => PlanedCigarreteData(
        id: index + 1,
        planId: index + 1,
        planedTime: start.add(Duration(days: index, hours: 10)),
        status: CigarreteStatus.missed,
      ),
    );
    final cravings = List.generate(
      10,
      (index) => CravingEventData(
        id: index + 1,
        timestamp: start.add(Duration(days: index, hours: 9)),
        intensity: 6,
        trigger: '',
        resolved: true,
      ),
    );

    final achievements = buildRecordsAchievements(
      now: start.add(const Duration(days: 9, hours: 12)),
      plans: plans,
      plannedCigarettes: plannedCigarettes,
      smokingEvents: const [],
      cravings: cravings,
    );
    final unlocked = achievements
        .where((achievement) => achievement.unlocked)
        .map((achievement) => achievement.id);

    expect(unlocked, contains(AchievementId.firstSkip));
    expect(unlocked, contains(AchievementId.skips10));
    expect(unlocked, contains(AchievementId.smokeFreeWeek));
    expect(unlocked, contains(AchievementId.firstCravingLog));
    expect(unlocked, contains(AchievementId.cravings10));
    expect(unlocked, isNot(contains(AchievementId.skips25)));
    expect(unlocked, isNot(contains(AchievementId.smokeFreeMonth)));
  });
}
