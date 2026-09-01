// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'craving_events_dao.dart';

// ignore_for_file: type=lint
mixin _$CravingEventsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CravingEventTable get cravingEvent => attachedDatabase.cravingEvent;
  CravingEventsDaoManager get managers => CravingEventsDaoManager(this);
}

class CravingEventsDaoManager {
  final _$CravingEventsDaoMixin _db;
  CravingEventsDaoManager(this._db);
  $$CravingEventTableTableManager get cravingEvent =>
      $$CravingEventTableTableManager(_db.attachedDatabase, _db.cravingEvent);
}
