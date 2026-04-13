part of 'salary_report_cubit.dart';

class SalaryReportState {
  final bool isLoading;
  final double salary;
  final String currency;
  final double monthlyExpenses;
  final double familyTransfers;
  final double recurringCommitments;
  final double savingsGoals;
  final double netIncome;
  final double savingsRate;
  final int selectedYear;
  final int selectedMonth;
  final String? error;

  const SalaryReportState({
    this.isLoading = false,
    this.salary = 0,
    this.currency = 'SAR',
    this.monthlyExpenses = 0,
    this.familyTransfers = 0,
    this.recurringCommitments = 0,
    this.savingsGoals = 0,
    this.netIncome = 0,
    this.savingsRate = 0,
    this.selectedYear = 0,
    this.selectedMonth = 0,
    this.error,
  });

  SalaryReportState copyWith({
    bool? isLoading,
    double? salary,
    String? currency,
    double? monthlyExpenses,
    double? familyTransfers,
    double? recurringCommitments,
    double? savingsGoals,
    double? netIncome,
    double? savingsRate,
    int? selectedYear,
    int? selectedMonth,
    String? error,
  }) {
    return SalaryReportState(
      isLoading: isLoading ?? this.isLoading,
      salary: salary ?? this.salary,
      currency: currency ?? this.currency,
      monthlyExpenses: monthlyExpenses ?? this.monthlyExpenses,
      familyTransfers: familyTransfers ?? this.familyTransfers,
      recurringCommitments: recurringCommitments ?? this.recurringCommitments,
      savingsGoals: savingsGoals ?? this.savingsGoals,
      netIncome: netIncome ?? this.netIncome,
      savingsRate: savingsRate ?? this.savingsRate,
      selectedYear: selectedYear ?? this.selectedYear,
      selectedMonth: selectedMonth ?? this.selectedMonth,
      error: error,
    );
  }
}
