import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';

abstract class PlanRepository {
  Stream<UserPlanEntity?> watchActivePlan();
  Future<UserPlanEntity?> getActivePlan();
  Future<List<UserPlanEntity>> getAllPlans();
  Future<UserPlanEntity> createPlan({
    required PlanType planType,
    required double monthlyBudget,
    required String currency,
  });
  Future<void> setActivePlan(int id);
  Future<void> updateBudget(int id, double budget);
  Future<void> deletePlan(int id);
}
