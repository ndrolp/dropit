import 'package:drift/drift.dart';

import "../tables/smoking_event.dart";
import "../database.dart";

part "smoking_event_dao.g.dart";

@DriftAccessor(tables: [SmokingEvent])
class SmokingEventDao extends DatabaseAccessor<AppDatabase>
    with _$SmokingEventDaoMixin {
  SmokingEventDao(AppDatabase db) : super(db);

  Future<List<SmokingEventData>> getAllSmokingEvents() async {
    return await select(smokingEvent).get();
  }

  Future<List<SmokingEventData>> getUnplannedEventsForDate(
    DateTime date,
  ) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    return (select(smokingEvent)
          ..where(
            (event) =>
                event.planned.equals(false) &
                event.timestampt.isBiggerOrEqualValue(start) &
                event.timestampt.isSmallerThanValue(end),
          )
          ..orderBy([
            (event) => OrderingTerm(
              expression: event.timestampt,
              mode: OrderingMode.asc,
            ),
          ]))
        .get();
  }

  Future<void> insertSmokingEvent(
    SmokingEventCompanion smokingEventCompanion,
  ) async {
    await into(smokingEvent).insert(smokingEventCompanion);
  }

  Future<void> updateSmokingEvent(SmokingEventData smokingEventData) async {
    await update(smokingEvent).replace(smokingEventData);
  }

  Future<void> deleteSmokingEvent(int id) async {
    await (delete(smokingEvent)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<Map<DateTime, int>> getEventsPerDay() async {
    final events = await select(smokingEvent).get();

    final Map<DateTime, int> eventsPerDay = {};

    for (final event in events) {
      final date = DateTime(
        event.timestampt.year,
        event.timestampt.month,
        event.timestampt.day,
      );

      eventsPerDay[date] = (eventsPerDay[date] ?? 0) + 1;
    }

    return eventsPerDay;
  }

  Future<List<double>> getSavedMoney() async {
    final eventsPerDay = await getEventsPerDay();

    final userProfile = await (select(
      db.userProfile,
    )..limit(1)).getSingleOrNull();

    if (userProfile == null) {
      return [];
    }

    final cigarettesPerDay = userProfile.cigarettesPerDay;
    final pricePerPack = userProfile.pricePerPack;
    final cigarettesPerPack = userProfile.cigarettesPerPack;
    final pricePerCigarette = pricePerPack / cigarettesPerPack;

    final List<double> dailySavings = [];

    for (final entry in eventsPerDay.entries) {
      final eventsCount = entry.value;

      final savedCigarettes = cigarettesPerDay - eventsCount;
      final savedMoney = savedCigarettes * pricePerCigarette;

      dailySavings.add(savedMoney);
    }

    return dailySavings;
  }

  Future<double> getSavedMoneyValue() async {
    final dailySavings = await getSavedMoney();

    final totalSavedMoney = dailySavings.fold(0.0, (sum, value) => sum + value);

    return totalSavedMoney;
  }

  Future<int> getTodaySmokingEventsCount() async {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final tomorrowStart = todayStart.add(const Duration(days: 1));

    final countQuery = select(smokingEvent)
      ..where(
        (event) =>
            event.planned.equals(false) &
            event.timestampt.isBiggerOrEqualValue(todayStart) &
            event.timestampt.isSmallerThanValue(tomorrowStart),
      );

    final count = await countQuery.get();

    return count.length;
  }
}
