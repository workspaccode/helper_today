import 'package:helper_today/database/daos/report_dao.dart';
import 'package:helper_today/features/reports/domain/entities/report_entity.dart';
import 'package:helper_today/features/reports/domain/repositories/report_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ReportRepository)
class ReportRepositoryImpl implements ReportRepository {
  const ReportRepositoryImpl(this._reportDao);
  final ReportDao _reportDao;

  @override
  Future<ReportEntity> getDashboardReport({
    required DateTime start,
    required DateTime end,
    required String currency,
  }) async {
    final stats = await _reportDao.getDashboardSummary(start: start, end: end);
    final categoryBreakdown = await _reportDao.getCategoryBreakdown(start: start, end: end);

    return ReportEntity(
      totalOrders: stats.totalOrders,
      paidOrders: stats.paidOrders,
      pendingOrders: stats.pendingOrders,
      overdueOrders: stats.overdueOrders,
      totalSpent: stats.totalSpent,
      totalPending: stats.totalPending,
      currency: currency,
      monthlyTotals: const [],
      categoryBreakdown: categoryBreakdown,
    );
  }

  @override
  Stream<List<MonthlyTotal>> watchMonthlyTotals(int year) {
    final start = DateTime(year, 1);
    final end = DateTime(year + 1, 1);
    return _reportDao.watchExpenseSeries(start: start, end: end).map((rows) {
      final monthlyMap = <int, double>{};
      for (final row in rows) {
        final month = row.createdAt.month;
        monthlyMap[month] = (monthlyMap[month] ?? 0.0) + row.amount;
      }
      return monthlyMap.entries
          .map((e) => MonthlyTotal(year: year, month: e.key, total: e.value))
          .toList()
        ..sort((a, b) => a.month.compareTo(b.month));
    });
  }

  @override
  Future<List<MonthlyTotal>> getMonthlyTotals(int year) async {
    final totals = <MonthlyTotal>[];
    for (var month = 1; month <= 12; month++) {
      final total = await _reportDao.getMonthlyTotal(year, month);
      if (total > 0) {
        totals.add(MonthlyTotal(year: year, month: month, total: total));
      }
    }
    return totals;
  }

  @override
  Future<Map<String, double>> getCategoryBreakdown({
    required DateTime start,
    required DateTime end,
  }) =>
      _reportDao.getCategoryBreakdown(start: start, end: end);
}
