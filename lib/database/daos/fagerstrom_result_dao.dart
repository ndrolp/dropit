import 'package:drift/drift.dart';

import '../tables/fagerstrom_result.dart';
import '../database.dart';

part 'fagerstrom_result_dao.g.dart';

@DriftAccessor(tables: [FagerstromResult])
class FagerstromResultDao extends DatabaseAccessor<AppDatabase>
    with _$FagerstromResultDaoMixin {
  FagerstromResultDao(AppDatabase db) : super(db);

  Future<List<FagerstromResultData>> getAllFagerstromResults() async {
    return await select(fagerstromResult).get();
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

  Future<void> deleteFagerstromResult(int id) async {
    await (delete(fagerstromResult)..where((tbl) => tbl.id.equals(id))).go();
  }
}
