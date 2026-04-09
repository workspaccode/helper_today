import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/categories_table.dart';
import 'package:helper_today/database/tables/orders_table.dart';
import 'package:helper_today/database/tables/sms_records_table.dart';

part 'orders_dao.g.dart';

class OrderWithDetails {
  const OrderWithDetails({
    required this.order,
    this.category,
    this.smsRecord,
  });
  final OrderRow order;
  final CategoryRow? category;
  final SmsRecordRow? smsRecord;
}

@DriftAccessor(tables: [OrdersTable, CategoriesTable, SmsRecordsTable])
class OrdersDao extends DatabaseAccessor<AppDatabase>
    with _$OrdersDaoMixin {
  OrdersDao(super.db);

  Stream<List<OrderRow>> watchAll() =>
      (select(ordersTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Stream<List<OrderRow>> watchByStatus(String status) =>
      (select(ordersTable)
            ..where((t) => t.status.equals(status))
            ..orderBy([(t) => OrderingTerm.asc(t.dueDate)]))
          .watch();

  Stream<List<OrderRow>> watchOverdue() =>
      (select(ordersTable)
            ..where(
              (t) => t.status.equals('pending') &
                  t.dueDate.isSmallerThanValue(DateTime.now()),
            ))
          .watch();

  Future<List<OrderRow>> getOverdueOrders() =>
      (select(ordersTable)
            ..where(
              (t) => t.status.equals('pending') &
                  t.dueDate.isSmallerThanValue(DateTime.now()),
            ))
          .get();

  Future<int> batchUpdateOverdue() async {
    final overdue = await getOverdueOrders();
    var updated = 0;
    for (final order in overdue) {
      await (update(ordersTable)..where((t) => t.id.equals(order.id))).write(
        const OrdersTableCompanion(status: Value('overdue')),
      );
      updated++;
    }
    return updated;
  }

  Future<OrderRow?> getById(int id) =>
      (select(ordersTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<OrderRow>> getByMonth(int year, int month) {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    return (select(ordersTable)
          ..where(
            (t) =>
                t.createdAt.isBiggerOrEqualValue(start) &
                t.createdAt.isSmallerThanValue(end),
          ))
        .get();
  }

  Future<int> insertOrder(OrdersTableCompanion entry) =>
      into(ordersTable).insert(entry);

  Future<bool> updateOrder(OrdersTableCompanion entry) =>
      (update(ordersTable)).replace(entry);

  Future<void> updateStatus(int id, String status) =>
      (update(ordersTable)..where((t) => t.id.equals(id))).write(
        OrdersTableCompanion(
          status: Value(status),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<void> linkSms(int orderId, int smsId) =>
      (update(ordersTable)..where((t) => t.id.equals(orderId))).write(
        OrdersTableCompanion(
          smsId: Value(smsId),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<int> deleteOrder(int id) =>
      (delete(ordersTable)..where((t) => t.id.equals(id))).go();
}
