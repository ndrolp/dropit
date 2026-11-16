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
                event.plannedCigaretteId.isNull() &
                event.timestamp.isBiggerOrEqualValue(start) &
                event.timestamp.isSmallerThanValue(end),
          )
          ..orderBy([
            (event) => OrderingTerm(
              expression: event.timestamp,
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
}
