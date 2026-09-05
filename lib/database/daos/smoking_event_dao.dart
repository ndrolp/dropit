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

  Future<double> getSavedMoney() async {
    final eventsPerDay = await getEventsPerDay();

    final userProfile = await (select(
      db.userProfile,
    )..limit(1)).getSingleOrNull();

    if (userProfile == null) {
      return 0.0;
    }

    final cigarettesPerDay = userProfile.cigarettesPerDay;
    final pricePerPack = userProfile.pricePerPack;
    final cigarettesPerPack = userProfile.cigarettesPerPack;
    final pricePerCigarette = pricePerPack / cigarettesPerPack;

    final List<double> dailySavings = [];

    for (final entry in eventsPerDay.entries) {
      final date = entry.key;
      final eventsCount = entry.value;

      final savedCigarettes = cigarettesPerDay - eventsCount;
      final savedMoney = savedCigarettes * pricePerCigarette;

      dailySavings.add(savedMoney);
    }

    final totalSavedMoney = dailySavings.fold(0.0, (sum, value) => sum + value);

    return totalSavedMoney;
  }
}
