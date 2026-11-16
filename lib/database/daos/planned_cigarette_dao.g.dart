// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planned_cigarette_dao.dart';

// ignore_for_file: type=lint
mixin _$PlannedCigaretteDaoMixin on DatabaseAccessor<AppDatabase> {
  $PlannedCigaretteTable get plannedCigarette =>
      attachedDatabase.plannedCigarette;
  PlannedCigaretteDaoManager get managers => PlannedCigaretteDaoManager(this);
}

class PlannedCigaretteDaoManager {
  final _$PlannedCigaretteDaoMixin _db;
  PlannedCigaretteDaoManager(this._db);
  $$PlannedCigaretteTableTableManager get plannedCigarette =>
      $$PlannedCigaretteTableTableManager(
        _db.attachedDatabase,
        _db.plannedCigarette,
      );
}
