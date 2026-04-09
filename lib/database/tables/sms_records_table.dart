import 'package:drift/drift.dart';

@DataClassName('SmsRecordRow')
class SmsRecordsTable extends Table {
  @override
  String get tableName => 'sms_records';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get sender => text()();
  TextColumn get body => text()();
  RealColumn get amount => real().nullable()();
  DateTimeColumn get receivedAt => dateTime()();
  TextColumn get bankName => text().nullable()();
  BoolColumn get isLinked =>
      boolean().withDefault(const Constant(false))();
  TextColumn get currency =>
      text().withDefault(const Constant('SAR'))();
  TextColumn get referenceNumber => text().nullable()();
  TextColumn get rawHash => text().unique()();
  TextColumn get parseStatus =>
      text().withDefault(const Constant('failed'))();
  IntColumn get matchedOrderId => integer().nullable()();
}
