// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_commitments_dao.dart';

// ignore_for_file: type=lint
mixin _$RecurringCommitmentsDaoMixin on DatabaseAccessor<AppDatabase> {
  $RecurringCommitmentsTableTable get recurringCommitmentsTable =>
      attachedDatabase.recurringCommitmentsTable;
  RecurringCommitmentsDaoManager get managers =>
      RecurringCommitmentsDaoManager(this);
}

class RecurringCommitmentsDaoManager {
  final _$RecurringCommitmentsDaoMixin _db;
  RecurringCommitmentsDaoManager(this._db);
  $$RecurringCommitmentsTableTableTableManager get recurringCommitmentsTable =>
      $$RecurringCommitmentsTableTableTableManager(
          _db.attachedDatabase, _db.recurringCommitmentsTable);
}
