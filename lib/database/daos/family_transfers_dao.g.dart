// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_transfers_dao.dart';

// ignore_for_file: type=lint
mixin _$FamilyTransfersDaoMixin on DatabaseAccessor<AppDatabase> {
  $SmsRecordsTableTable get smsRecordsTable => attachedDatabase.smsRecordsTable;
  $FamilyTransfersTableTable get familyTransfersTable =>
      attachedDatabase.familyTransfersTable;
  FamilyTransfersDaoManager get managers => FamilyTransfersDaoManager(this);
}

class FamilyTransfersDaoManager {
  final _$FamilyTransfersDaoMixin _db;
  FamilyTransfersDaoManager(this._db);
  $$SmsRecordsTableTableTableManager get smsRecordsTable =>
      $$SmsRecordsTableTableTableManager(
          _db.attachedDatabase, _db.smsRecordsTable);
  $$FamilyTransfersTableTableTableManager get familyTransfersTable =>
      $$FamilyTransfersTableTableTableManager(
          _db.attachedDatabase, _db.familyTransfersTable);
}
