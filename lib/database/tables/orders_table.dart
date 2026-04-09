import 'package:drift/drift.dart';
import 'package:helper_today/database/tables/categories_table.dart';
import 'package:helper_today/database/tables/sms_records_table.dart';

@DataClassName('OrderRow')
class OrdersTable extends Table {
  @override
  String get tableName => 'orders';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  RealColumn get amount => real()();
  TextColumn get currency =>
      text().withDefault(const Constant('SAR'))();
  DateTimeColumn get dueDate => dateTime()();
  TextColumn get status =>
      text().withDefault(const Constant('pending'))();
  IntColumn get categoryId => integer()
      .nullable()
      .references(CategoriesTable, #id, onDelete: KeyAction.setNull)();
  IntColumn get smsId => integer()
      .nullable()
      .references(SmsRecordsTable, #id, onDelete: KeyAction.setNull)();
  TextColumn get planType =>
      text().withDefault(const Constant('normal'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
