// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planed_cigarrete_dao.dart';

// ignore_for_file: type=lint
mixin _$PlanedCigarreteDaoMixin on DatabaseAccessor<AppDatabase> {
  $PlanedCigarreteTable get planedCigarrete => attachedDatabase.planedCigarrete;
  PlanedCigarreteDaoManager get managers => PlanedCigarreteDaoManager(this);
}

class PlanedCigarreteDaoManager {
  final _$PlanedCigarreteDaoMixin _db;
  PlanedCigarreteDaoManager(this._db);
  $$PlanedCigarreteTableTableManager get planedCigarrete =>
      $$PlanedCigarreteTableTableManager(
        _db.attachedDatabase,
        _db.planedCigarrete,
      );
}
