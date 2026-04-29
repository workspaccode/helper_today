// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plans_dao.dart';

// ignore_for_file: type=lint
mixin _$PlansDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserPlansTableTable get userPlansTable => attachedDatabase.userPlansTable;
  PlansDaoManager get managers => PlansDaoManager(this);
}

class PlansDaoManager {
  final _$PlansDaoMixin _db;
  PlansDaoManager(this._db);
  $$UserPlansTableTableTableManager get userPlansTable =>
      $$UserPlansTableTableTableManager(
          _db.attachedDatabase, _db.userPlansTable);
}
