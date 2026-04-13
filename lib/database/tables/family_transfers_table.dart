import 'package:drift/drift.dart';
import 'package:helper_today/database/tables/sms_records_table.dart';

@DataClassName('FamilyTransferRow')
class FamilyTransfersTable extends Table {
  @override
  String get tableName => 'family_transfers';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get recipientName => text().withLength(min: 1, max: 100)();
  TextColumn get relationship => text().withDefault(const Constant('family'))();
  RealColumn get amount => real()();
  TextColumn get currency => text().withDefault(const Constant('SAR'))();
  RealColumn get amountInBaseCurrency => real().nullable()();
  DateTimeColumn get transferDate => dateTime()();
  TextColumn get notes => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('completed'))();
  IntColumn get smsProofId => integer()
      .nullable()
      .references(SmsRecordsTable, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
