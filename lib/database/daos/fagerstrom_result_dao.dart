import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/fagerstrom_result.dart';

part 'fagerstrom_result_dao.g.dart';

@DriftAccessor(tables: [FagerstromResult])
class FagerstromResultDao extends DatabaseAccessor<AppDatabase>
    with _$FagerstromResultDaoMixin {
  FagerstromResultDao(AppDatabase db) : super(db);

  Future<void> deleteFagerstromResult(int id) async {
    await (delete(fagerstromResult)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<List<FagerstromResultData>> getAllFagerstromResults() async {
    return await select(fagerstromResult).get();
  }

  Future<FagerstromResultData> getLastResult() async {
    final query = select(fagerstromResult)
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.id)])
      ..limit(1);
    return await query.getSingle();
  }

  Future<void> insertFagerstromResult(
    FagerstromResultCompanion fagerstromResultCompanion,
  ) async {
    await into(fagerstromResult).insert(fagerstromResultCompanion);
  }

  Future<void> updateFagerstromResult(
    FagerstromResultData fagerstromResultData,
  ) async {
    await update(fagerstromResult).replace(fagerstromResultData);
  }

  Future<bool> isFagerstromResultExists(int id) async {
    final query = select(fagerstromResult)..where((tbl) => tbl.id.equals(id));
    final result = await query.getSingleOrNull();
    return result != null;
  }

  Future<bool> existsFagerstromResult() async {
    final query = select(fagerstromResult)..limit(1);
    final result = await query.getSingleOrNull();
    return result != null;
  }

  Future<FagerstromResultData?> getLastFagerstromResult() async {
    final query = select(fagerstromResult)
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.id)])
      ..limit(1);
    return await query.getSingleOrNull();
  }
}
