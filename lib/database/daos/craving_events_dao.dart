import 'package:drift/drift.dart';

import "../tables/craving_event.dart";
import "../database.dart";

part "craving_events_dao.g.dart";

@DriftAccessor(tables: [CravingEvent])
class CravingEventsDao extends DatabaseAccessor<AppDatabase>
    with _$CravingEventsDaoMixin {
  CravingEventsDao(AppDatabase db) : super(db);

  Future<List<CravingEventData>> getAllCravingEvents() async {
    return await select(cravingEvent).get();
  }

  Future<void> insertCravingEvent(
    CravingEventCompanion cravingEventCompanion,
  ) async {
    await into(cravingEvent).insert(cravingEventCompanion);
  }

  Future<void> updateCravingEvent(CravingEventData cravingEventData) async {
    await update(cravingEvent).replace(cravingEventData);
  }

  Future<void> deleteCravingEvent(int id) async {
    await (delete(cravingEvent)..where((tbl) => tbl.id.equals(id))).go();
  }
}
