import 'package:drift/drift.dart';
import 'package:helper_today/database/tables/orders_table.dart';

@DataClassName('InvoiceRow')
class InvoicesTable extends Table {
  @override
  String get tableName => 'invoices';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get orderId =>
      integer().references(OrdersTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get pdfPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get smsProof => text().nullable()();
  RealColumn get totalAmount => real()();
  TextColumn get currency =>
      text().withDefault(const Constant('SAR'))();
  TextColumn get invoiceNumber => text().unique()();
}
