import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/reports/data/services/budget_monitor_service.dart';
import 'package:helper_today/features/reports/domain/entities/report_entity.dart';
import 'package:helper_today/features/reports/domain/repositories/report_repository.dart';
import 'package:injectable/injectable.dart';

sealed class ReportState {}

class ReportInitial extends ReportState {}

class ReportLoading extends ReportState {}

class ReportLoaded extends ReportState {
  ReportLoaded(this.report);
  final ReportEntity report;
}

class ReportError extends ReportState {
  ReportError(this.message);
  final String message;
}

@injectable
class ReportCubit extends Cubit<ReportState> {
  ReportCubit(this._repository, this._budgetService) : super(ReportInitial());
  final ReportRepository _repository;
  final BudgetMonitorService _budgetService;

  Future<void> loadThisMonth() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1);
    final end = DateTime(now.year, now.month + 1, 1);
    await _loadReport(start, end);
  }

  Future<void> loadThisYear() async {
    final now = DateTime.now();
    final start = DateTime(now.year, 1, 1);
    final end = DateTime(now.year + 1, 1, 1);
    await _loadReport(start, end);
  }

  Future<void> loadCustomRange(DateTime start, DateTime end) async {
    await _loadReport(start, end);
  }

  Future<void> _loadReport(DateTime start, DateTime end) async {
    try {
      emit(ReportLoading());
      final report = await _repository.getDashboardReport(
        start: start,
        end: end,
        currency: 'SAR',
      );
      emit(ReportLoaded(report));
    } catch (e) {
      emit(ReportError(e.toString()));
    }
  }

  Future<List<MonthlyTotal>> getMonthlyTotals(int year) async {
    return _repository.getMonthlyTotals(year);
  }

  Future<Map<String, double>> getCategoryBreakdown({
    required DateTime start,
    required DateTime end,
  }) async {
    return _repository.getCategoryBreakdown(start: start, end: end);
  }

  Future<BudgetAlert?> checkBudget() async {
    return _budgetService.checkMonthlyBudget();
  }
}
