import 'package:equatable/equatable.dart';

class ReportEntity extends Equatable {
  const ReportEntity({
    required this.totalOrders,
    required this.paidOrders,
    required this.pendingOrders,
    required this.overdueOrders,
    required this.totalSpent,
    required this.totalPending,
    required this.currency,
    required this.monthlyTotals,
    required this.categoryBreakdown,
  });

  final int totalOrders;
  final int paidOrders;
  final int pendingOrders;
  final int overdueOrders;
  final double totalSpent;
  final double totalPending;
  final String currency;
  final List<MonthlyTotal> monthlyTotals;
  final Map<String, double> categoryBreakdown;

  double get paidPercentage => totalOrders > 0 ? (paidOrders / totalOrders) * 100 : 0;
  double get pendingPercentage => totalOrders > 0 ? (pendingOrders / totalOrders) * 100 : 0;
  double get overduePercentage => totalOrders > 0 ? (overdueOrders / totalOrders) * 100 : 0;

  @override
  List<Object?> get props => [
        totalOrders,
        paidOrders,
        pendingOrders,
        overdueOrders,
        totalSpent,
        totalPending,
        currency,
        monthlyTotals,
        categoryBreakdown,
      ];
}

class MonthlyTotal extends Equatable {
  const MonthlyTotal({
    required this.year,
    required this.month,
    required this.total,
  });

  final int year;
  final int month;
  final double total;

  String get label {
    final months = [
      '', 'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    return '${months[month]} $year';
  }

  @override
  List<Object?> get props => [year, month, total];
}
