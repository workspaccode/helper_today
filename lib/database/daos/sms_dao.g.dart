// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_dao.dart';

// ignore_for_file: type=lint
mixin _$SmsDaoMixin on DatabaseAccessor<AppDatabase> {
  $SmsRecordsTableTable get smsRecordsTable => attachedDatabase.smsRecordsTable;
  SmsDaoManager get managers => SmsDaoManager(this);
}

class SmsDaoManager {
  final _$SmsDaoMixin _db;
  SmsDaoManager(this._db);
  $$SmsRecordsTableTableTableManager get smsRecordsTable =>
      $$SmsRecordsTableTableTableManager(
          _db.attachedDatabase, _db.smsRecordsTable);
}
