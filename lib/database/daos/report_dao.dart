import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/orders_table.dart';

part 'report_dao.g.dart';

class DashboardStats {
  const DashboardStats({
    required this.totalOrders,
    required this.paidOrders,
    required this.pendingOrders,
    required this.overdueOrders,
    required this.totalSpent,
    required this.totalPending,
  });
  final int totalOrders;
  final int paidOrders;
  final int pendingOrders;
  final int overdueOrders;
  final double totalSpent;
  final double totalPending;
}

class MonthlyExpense {
  const MonthlyExpense({
    required this.year,
    required this.month,
    required this.total,
    required this.currency,
  });
  final int year;
  final int month;
  final double total;
  final String currency;
}

@DriftAccessor(tables: [OrdersTable])
class ReportDao extends DatabaseAccessor<AppDatabase>
    with _$ReportDaoMixin {
  ReportDao(super.db);

  Future<DashboardStats> getDashboardSummary({
    required DateTime start,
    required DateTime end,
  }) async {
    final query = select(ordersTable)
      ..where(
        (t) =>
            t.createdAt.isBiggerOrEqualValue(start) &
            t.createdAt.isSmallerThanValue(end),
      );
    final rows = await query.get();

    final paid = rows.where((r) => r.status == 'paid').toList();
    final pending = rows.where((r) => r.status == 'pending').toList();
    final overdue = rows.where((r) => r.status == 'overdue').toList();

    return DashboardStats(
      totalOrders: rows.length,
      paidOrders: paid.length,
      pendingOrders: pending.length,
      overdueOrders: overdue.length,
      totalSpent: paid.fold(0.0, (sum, r) => sum + r.amount),
      totalPending: pending.fold(0.0, (sum, r) => sum + r.amount) +
          overdue.fold(0.0, (sum, r) => sum + r.amount),
    );
  }

  Stream<List<OrderRow>> watchExpenseSeries({
    required DateTime start,
    required DateTime end,
  }) =>
      (select(ordersTable)
            ..where(
              (t) =>
                  t.status.equals('paid') &
                  t.createdAt.isBiggerOrEqualValue(start) &
                  t.createdAt.isSmallerThanValue(end),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .watch();

  Future<Map<String, double>> getCategoryBreakdown({
    required DateTime start,
    required DateTime end,
  }) async {
    final rows = await (select(ordersTable)
          ..where(
            (t) =>
                t.status.equals('paid') &
                t.createdAt.isBiggerOrEqualValue(start) &
                t.createdAt.isSmallerThanValue(end),
          ))
        .get();

    final breakdown = <String, double>{};
    for (final row in rows) {
      final key = row.categoryId?.toString() ?? 'uncategorized';
      breakdown[key] = (breakdown[key] ?? 0.0) + row.amount;
    }
    return breakdown;
  }

  Future<double> getMonthlyTotal(int year, int month) async {
    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    final rows = await (select(ordersTable)
          ..where(
            (t) =>
                t.status.equals('paid') &
                t.createdAt.isBiggerOrEqualValue(start) &
                t.createdAt.isSmallerThanValue(end),
          ))
        .get();
    return rows.fold<double>(0.0, (sum, r) => sum + r.amount);
  }
}
