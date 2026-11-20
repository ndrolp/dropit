import 'package:dropit/core/models/plan_restart.dart';
import 'package:dropit/database/database.dart';

/// The [count] calendar days ending with the one [from] falls on, most
/// recent first: each with its Daily plan's target (null without one) and
/// how many Smoking events fell on it.
Future<List<RecentDay>> loadRecentDays(
  AppDatabase db,
  DateTime from, {
  int count = planRestartDays,
}) async => [
  for (var back = 0; back < count; back++)
    await _recentDay(db, DateTime(from.year, from.month, from.day - back)),
];

Future<RecentDay> _recentDay(AppDatabase db, DateTime day) async => RecentDay(
  target: (await db.dailyPlanDao.getPlanForDay(day))?.targetCigarettes,
  smoked: await db.smokingEventDao.countOnDay(day),
);
