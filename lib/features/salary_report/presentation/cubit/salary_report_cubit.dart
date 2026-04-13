import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/daos/family_transfers_dao.dart';
import 'package:helper_today/database/daos/recurring_commitments_dao.dart';
import 'package:helper_today/database/daos/savings_goals_dao.dart';

part 'salary_report_state.dart';

class SalaryReportCubit extends Cubit<SalaryReportState> {
  final OrdersDao _ordersDao;
  final FamilyTransfersDao _familyTransfersDao;
  final RecurringCommitmentsDao _recurringCommitmentsDao;
  final SavingsGoalsDao _savingsGoalsDao;

  SalaryReportCubit(
    this._ordersDao,
    this._familyTransfersDao,
    this._recurringCommitmentsDao,
    this._savingsGoalsDao,
  ) : super(const SalaryReportState());

  Future<void> loadReport({
    required double salary,
    required String currency,
    int year = 0,
    int month = 0,
  }) async {
    final now = DateTime.now();
    final targetYear = year == 0 ? now.year : year;
    final targetMonth = month == 0 ? now.month : month;

    emit(state.copyWith(
      isLoading: true,
      salary: salary,
      currency: currency,
      selectedYear: targetYear,
      selectedMonth: targetMonth,
    ));

    try {
      final startDate = DateTime(targetYear, targetMonth, 1);
      final endDate = DateTime(targetYear, targetMonth + 1, 0, 23, 59, 59);

      final orders = await _ordersDao.getByMonth(targetYear, targetMonth);
      final monthlyExpenses = orders
          .where((o) => o.currency == currency)
          .fold<double>(0, (sum, o) => sum + o.amount);

      final transfers = await _familyTransfersDao.getAll();
      final familyTransfers = transfers
          .where((t) =>
              t.transferDate
                  .isAfter(startDate.subtract(const Duration(seconds: 1))) &&
              t.transferDate
                  .isBefore(endDate.add(const Duration(seconds: 1))) &&
              t.currency == currency)
          .fold<double>(0, (sum, t) => sum + t.amount);

      final recurringCommitments =
          await _recurringCommitmentsDao.getTotalMonthlyAmount();
      final savingsGoals = await _savingsGoalsDao.getTotalSavings();

      final netIncome =
          salary - monthlyExpenses - familyTransfers - recurringCommitments;

      emit(state.copyWith(
        isLoading: false,
        monthlyExpenses: monthlyExpenses,
        familyTransfers: familyTransfers,
        recurringCommitments: recurringCommitments,
        savingsGoals: savingsGoals,
        netIncome: netIncome,
        savingsRate: salary > 0 ? (netIncome / salary) * 100 : 0,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void setSalary(double salary) {
    emit(state.copyWith(salary: salary));
    loadReport(
      salary: salary,
      currency: state.currency,
      year: state.selectedYear,
      month: state.selectedMonth,
    );
  }
}
