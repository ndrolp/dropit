import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/progress_ledger.dart';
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
        restarted: false,
      ),
    );
    final plannedCigarettes = List.generate(
      10,
      (index) => PlannedCigaretteData(
        id: index + 1,
        planId: index + 1,
        plannedTime: start.add(Duration(days: index, hours: 10)),
        status: CigaretteStatus.skipped,
      ),
    );
    final cravings = List.generate(
      10,
      (index) => CravingEventData(
        id: index + 1,
        timestamp: start.add(Duration(days: index, hours: 9)),
        intensity: 6,
        trigger: '',
        resisted: true,
      ),
    );

    final achievements = buildRecordsAchievements(
      ledger: buildProgressLedger(
        now: start.add(const Duration(days: 9, hours: 12)),
        plans: plans,
        plannedCigarettes: plannedCigarettes,
        smokingEvents: const [],
        profile: null,
      ),
      plannedCigarettes: plannedCigarettes,
      smokingEvents: const [],
      cravings: cravings,
    );
    final unlocked = achievements
        .where((achievement) => achievement.unlocked)
        .map((achievement) => achievement.id);

    expect(unlocked, contains(AchievementId.firstSkip));
    expect(unlocked, contains(AchievementId.skips5));
    expect(unlocked, contains(AchievementId.skips10));
    expect(unlocked, contains(AchievementId.planActions5));
    expect(unlocked, contains(AchievementId.noExtrasWeek));
    expect(unlocked, contains(AchievementId.smokeFreeWeek));
    expect(unlocked, contains(AchievementId.smokeFree3Days));
    expect(unlocked, contains(AchievementId.firstCravingLog));
    expect(unlocked, contains(AchievementId.cravings5));
    expect(unlocked, contains(AchievementId.cravings10));
    expect(unlocked, isNot(contains(AchievementId.skips25)));
    expect(unlocked, isNot(contains(AchievementId.planActions25)));
    expect(unlocked, isNot(contains(AchievementId.noExtrasMonth)));
    expect(unlocked, isNot(contains(AchievementId.smokeFreeMonth)));
    expect(unlocked, isNot(contains(AchievementId.cravings25)));
  });

  test('reports progress toward the next skipped-cigarette level', () {
    final cigarettes = List.generate(
      12,
      (index) => PlannedCigaretteData(
        id: index + 1,
        planId: 1,
        plannedTime: DateTime(2026, 10, 1, 9).add(Duration(hours: index)),
        status: CigaretteStatus.skipped,
      ),
    );

    final progress = buildSkippedCigaretteProgress(cigarettes);

    expect(progress.skipped, 12);
    expect(progress.previousLevel, 10);
    expect(progress.nextLevel, 25);
    expect(progress.levelProgress, closeTo(2 / 15, 0.001));
  });
}
