import 'package:helper_today/database/daos/report_dao.dart';
import 'package:helper_today/features/plans/domain/repositories/plan_repository.dart';
import 'package:injectable/injectable.dart';

class BudgetAlert {
  const BudgetAlert({
    required this.type,
    required this.message,
    required this.currentSpent,
    required this.budgetLimit,
    required this.percentage,
    this.color,
  });

  final BudgetAlertType type;
  final String message;
  final double currentSpent;
  final double budgetLimit;
  final double percentage;
  final int? color;
}

enum BudgetAlertType { safe, caution, warning, exceeded }

@injectable
class BudgetMonitorService {
  BudgetMonitorService(this._reportDao, this._planRepository);

  final ReportDao _reportDao;
  final PlanRepository _planRepository;

  Future<BudgetAlert?> checkMonthlyBudget() async {
    final activePlan = await _planRepository.getActivePlan();
    if (activePlan == null) return null;

    // Skip if no budget set
    if (activePlan.monthlyBudget <= 0) return null;

    final now = DateTime.now();
    final stats = await _reportDao.getDashboardSummary(
      start: DateTime(now.year, now.month, 1),
      end: DateTime(now.year, now.month + 1, 1),
    );

    final spent = stats.totalSpent;
    final budget = activePlan.monthlyBudget;
    final percentage = (spent / budget) * 100;

    // Determine alert type
    if (percentage >= 100) {
      return BudgetAlert(
        type: BudgetAlertType.exceeded,
        message: 'لقد تجاوزت ميزانيتك الشهرية!',
        currentSpent: spent,
        budgetLimit: budget,
        percentage: percentage,
        color: 0xFFEF5350, // budgetDanger
      );
    } else if (percentage >= 80) {
      return BudgetAlert(
        type: BudgetAlertType.warning,
        message:
            'تحذير: استهلكت ${percentage.toStringAsFixed(0)}% من الميزانية',
        currentSpent: spent,
        budgetLimit: budget,
        percentage: percentage,
        color: 0xFFEF5350, // budgetDanger
      );
    } else if (percentage >= 60) {
      return BudgetAlert(
        type: BudgetAlertType.caution,
        message:
            'تنبيه: استهلكت ${percentage.toStringAsFixed(0)}% من الميزانية',
        currentSpent: spent,
        budgetLimit: budget,
        percentage: percentage,
        color: 0xFFFFA726, // budgetCaution
      );
    }

    return null; // Safe - no alert needed
  }

  BudgetAlertType getAlertType(double percentage) {
    if (percentage >= 100) return BudgetAlertType.exceeded;
    if (percentage >= 80) return BudgetAlertType.warning;
    if (percentage >= 60) return BudgetAlertType.caution;
    return BudgetAlertType.safe;
  }

  int getAlertColor(double percentage) {
    if (percentage >= 80) return 0xFFEF5350; // budgetDanger
    if (percentage >= 60) return 0xFFFFA726; // budgetCaution
    return 0xFF66BB6A; // budgetSafe
  }
}
