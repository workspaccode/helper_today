import 'package:helper_today/features/reports/domain/entities/report_entity.dart';

abstract class ReportRepository {
  Future<ReportEntity> getDashboardReport({
    required DateTime start,
    required DateTime end,
    required String currency,
  });
  Stream<List<MonthlyTotal>> watchMonthlyTotals(int year);
  Future<List<MonthlyTotal>> getMonthlyTotals(int year);
  Future<Map<String, double>> getCategoryBreakdown({
    required DateTime start,
    required DateTime end,
  });
}
