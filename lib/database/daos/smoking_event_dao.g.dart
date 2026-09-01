// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'smoking_event_dao.dart';

// ignore_for_file: type=lint
mixin _$SmokingEventDaoMixin on DatabaseAccessor<AppDatabase> {
  $SmokingEventTable get smokingEvent => attachedDatabase.smokingEvent;
  SmokingEventDaoManager get managers => SmokingEventDaoManager(this);
}

class SmokingEventDaoManager {
  final _$SmokingEventDaoMixin _db;
  SmokingEventDaoManager(this._db);
  $$SmokingEventTableTableManager get smokingEvent =>
      $$SmokingEventTableTableManager(_db.attachedDatabase, _db.smokingEvent);
}
