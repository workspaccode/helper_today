import 'package:drift/drift.dart';
import 'package:helper_today/database/tables/user_plans_table.dart';
import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';

class UserPlanModel {
  static UserPlanEntity fromRow(UserPlanRow row) => UserPlanEntity(
        id: row.id,
        planType: row.planType == 'expat' ? PlanType.expat : PlanType.normal,
        monthlyBudget: row.monthlyBudget,
        currency: row.currency,
        startDate: row.startDate,
        isActive: row.isActive,
      );

  static UserPlansTableCompanion toInsertCompanion({
    required String planType,
    required double monthlyBudget,
    required String currency,
    required DateTime startDate,
    bool isActive = false,
  }) =>
      UserPlansTableCompanion.insert(
        planType: planType,
        monthlyBudget: Value(monthlyBudget),
        currency: Value(currency),
        startDate: startDate,
        isActive: Value(isActive),
      );
}
