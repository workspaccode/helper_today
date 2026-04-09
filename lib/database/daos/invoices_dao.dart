import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/invoices_table.dart';
import 'package:helper_today/database/tables/orders_table.dart';

part 'invoices_dao.g.dart';

@DriftAccessor(tables: [InvoicesTable, OrdersTable])
class InvoicesDao extends DatabaseAccessor<AppDatabase>
    with _$InvoicesDaoMixin {
  InvoicesDao(super.db);

  Stream<List<InvoiceRow>> watchAll() =>
      (select(invoicesTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Stream<List<InvoiceRow>> watchByMonth(int year, int month) {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    return (select(invoicesTable)
          ..where(
            (t) =>
                t.createdAt.isBiggerOrEqualValue(start) &
                t.createdAt.isSmallerThanValue(end),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<List<InvoiceRow>> getByMonth(int year, int month) {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    return (select(invoicesTable)
          ..where(
            (t) =>
                t.createdAt.isBiggerOrEqualValue(start) &
                t.createdAt.isSmallerThanValue(end),
          ))
        .get();
  }

  Future<InvoiceRow?> getById(int id) =>
      (select(invoicesTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<InvoiceRow?> getByOrderId(int orderId) =>
      (select(invoicesTable)..where((t) => t.orderId.equals(orderId)))
          .getSingleOrNull();

  Future<int> countByMonth(int year, int month) async {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    final count = countAll(
      filter: invoicesTable.createdAt.isBiggerOrEqualValue(start) &
          invoicesTable.createdAt.isSmallerThanValue(end),
    );
    final query = selectOnly(invoicesTable)..addColumns([count]);
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  Future<int> insert(InvoicesTableCompanion entry) =>
      into(invoicesTable).insert(entry);

  Future<bool> updateInvoice(InvoicesTableCompanion entry) =>
      (update(invoicesTable)).replace(entry);

  Future<int> deleteById(int id) =>
      (delete(invoicesTable)..where((t) => t.id.equals(id))).go();
}
