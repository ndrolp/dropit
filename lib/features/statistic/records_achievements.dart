import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/progress_ledger.dart';

enum AchievementId {
  firstLog,
  firstPlanResolution,
  planActions5,
  planActions25,
  planActions100,
  firstSkip,
  noExtrasDay,
  noExtras3Days,
  noExtrasWeek,
  noExtrasMonth,
  skips5,
  skips10,
  skips25,
  skips50,
  skips100,
  skips250,
  skips500,
  smokeFreeDay,
  smokeFree3Days,
  smokeFreeWeek,
  smokeFree2Weeks,
  smokeFreeMonth,
  smokeFree3Months,
  smokeFreeYear,
  firstCravingLog,
  cravings5,
  cravings10,
  cravings25,
  cravings50,
  cravings100,
}

class Achievement {
  const Achievement(this.id, this.unlockedAt);

  final AchievementId id;
  final DateTime? unlockedAt;
  bool get unlocked => unlockedAt != null;
}

const skippedCigaretteLevels = [1, 5, 10, 25, 50, 100, 250, 500];

class SkippedCigaretteProgress {
  const SkippedCigaretteProgress({
    required this.skipped,
    required this.nextLevel,
  });

  final int skipped;
  final int? nextLevel;

  int get previousLevel {
    if (nextLevel == null) {
      return skippedCigaretteLevels.last;
    }
    final nextIndex = skippedCigaretteLevels.indexOf(nextLevel!);
    return nextIndex == 0 ? 0 : skippedCigaretteLevels[nextIndex - 1];
  }

  double get levelProgress {
    if (nextLevel == null) {
      return 1;
    }
    return (skipped - previousLevel) / (nextLevel! - previousLevel);
  }
}

SkippedCigaretteProgress buildSkippedCigaretteProgress(
  List<PlannedCigaretteData> plannedCigarettes,
) {
  final skipped = plannedCigarettes
      .where((cigarette) => cigarette.status == CigaretteStatus.skipped)
      .length;
  int? nextLevel;
  for (final level in skippedCigaretteLevels) {
    if (level > skipped) {
      nextLevel = level;
      break;
    }
  }
  return SkippedCigaretteProgress(skipped: skipped, nextLevel: nextLevel);
}

List<Achievement> buildRecordsAchievements({
  required ProgressLedger ledger,
  required List<PlannedCigaretteData> plannedCigarettes,
  required List<SmokingEventData> smokingEvents,
  required List<CravingEventData> cravings,
}) {
  final resolved =
      plannedCigarettes
          .where(
            (cigarette) =>
                cigarette.status != CigaretteStatus.scheduled &&
                cigarette.status != CigaretteStatus.pendingConfirmation,
          )
          .toList()
        ..sort((a, b) => a.plannedTime.compareTo(b.plannedTime));
  final skips =
      plannedCigarettes
          .where((cigarette) => cigarette.status == CigaretteStatus.skipped)
          .toList()
        ..sort((a, b) => a.plannedTime.compareTo(b.plannedTime));
  bool noUnplanned(DailySmokingRecord day) =>
      day.hasPlan && day.unplannedSmoked == 0;
  final longestStreak = ledger.longestStreak((day) => day.smokeFree);
  final longestNoExtrasStreak = ledger.longestStreak(noUnplanned);
  final firstNoExtrasDay = ledger.firstDay(noUnplanned);
  final sortedSmokingEvents = [...smokingEvents]
    ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  final firstEvent = sortedSmokingEvents.isEmpty
      ? null
      : sortedSmokingEvents.first.timestamp;
  final sortedCravings = [...cravings]
    ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

  return [
    Achievement(AchievementId.firstLog, firstEvent),
    Achievement(
      AchievementId.firstPlanResolution,
      resolved.isEmpty ? null : resolved.first.plannedTime,
    ),
    _countAchievement(
      AchievementId.planActions5,
      resolved,
      5,
      (cigarette) => cigarette.plannedTime,
    ),
    _countAchievement(
      AchievementId.planActions25,
      resolved,
      25,
      (cigarette) => cigarette.plannedTime,
    ),
    _countAchievement(
      AchievementId.planActions100,
      resolved,
      100,
      (cigarette) => cigarette.plannedTime,
    ),
    Achievement(
      AchievementId.firstSkip,
      skips.isEmpty ? null : skips.first.plannedTime,
    ),
    Achievement(AchievementId.noExtrasDay, firstNoExtrasDay),
    _streakAchievement(AchievementId.noExtras3Days, longestNoExtrasStreak, 3),
    _streakAchievement(AchievementId.noExtrasWeek, longestNoExtrasStreak, 7),
    _streakAchievement(AchievementId.noExtrasMonth, longestNoExtrasStreak, 30),
    _skipAchievement(AchievementId.skips5, skips, 5),
    _skipAchievement(AchievementId.skips10, skips, 10),
    _skipAchievement(AchievementId.skips25, skips, 25),
    _skipAchievement(AchievementId.skips50, skips, 50),
    _skipAchievement(AchievementId.skips100, skips, 100),
    _skipAchievement(AchievementId.skips250, skips, 250),
    _skipAchievement(AchievementId.skips500, skips, 500),
    Achievement(
      AchievementId.smokeFreeDay,
      longestStreak.$1 >= 1 ? longestStreak.$2 : null,
    ),
    _streakAchievement(AchievementId.smokeFree3Days, longestStreak, 3),
    Achievement(
      AchievementId.smokeFreeWeek,
      longestStreak.$1 >= 7 ? longestStreak.$2 : null,
    ),
    _streakAchievement(AchievementId.smokeFree2Weeks, longestStreak, 14),
    Achievement(
      AchievementId.smokeFreeMonth,
      longestStreak.$1 >= 30 ? longestStreak.$2 : null,
    ),
    _streakAchievement(AchievementId.smokeFree3Months, longestStreak, 90),
    _streakAchievement(AchievementId.smokeFreeYear, longestStreak, 365),
    Achievement(
      AchievementId.firstCravingLog,
      sortedCravings.isEmpty ? null : sortedCravings.first.timestamp,
    ),
    _countAchievement(
      AchievementId.cravings5,
      sortedCravings,
      5,
      (craving) => craving.timestamp,
    ),
    _countAchievement(
      AchievementId.cravings10,
      sortedCravings,
      10,
      (craving) => craving.timestamp,
    ),
    _countAchievement(
      AchievementId.cravings25,
      sortedCravings,
      25,
      (craving) => craving.timestamp,
    ),
    _countAchievement(
      AchievementId.cravings50,
      sortedCravings,
      50,
      (craving) => craving.timestamp,
    ),
    _countAchievement(
      AchievementId.cravings100,
      sortedCravings,
      100,
      (craving) => craving.timestamp,
    ),
  ];
}

Achievement _countAchievement<T>(
  AchievementId id,
  List<T> items,
  int count,
  DateTime Function(T item) timestamp,
) {
  if (items.length < count) {
    return Achievement(id, null);
  }
  return Achievement(id, timestamp(items[count - 1]));
}

Achievement _skipAchievement(
  AchievementId id,
  List<PlannedCigaretteData> skips,
  int count,
) => _countAchievement(id, skips, count, (cigarette) => cigarette.plannedTime);

Achievement _streakAchievement(
  AchievementId id,
  (int, DateTime?) streak,
  int days,
) => Achievement(id, streak.$1 >= days ? streak.$2 : null);
