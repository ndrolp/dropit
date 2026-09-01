// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fagerstrom_result_dao.dart';

// ignore_for_file: type=lint
mixin _$FagerstromResultDaoMixin on DatabaseAccessor<AppDatabase> {
  $FagerstromResultTable get fagerstromResult =>
      attachedDatabase.fagerstromResult;
  FagerstromResultDaoManager get managers => FagerstromResultDaoManager(this);
}

class FagerstromResultDaoManager {
  final _$FagerstromResultDaoMixin _db;
  FagerstromResultDaoManager(this._db);
  $$FagerstromResultTableTableManager get fagerstromResult =>
      $$FagerstromResultTableTableManager(
        _db.attachedDatabase,
        _db.fagerstromResult,
      );
}
