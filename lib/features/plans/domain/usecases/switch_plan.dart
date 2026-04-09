import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';
import 'package:helper_today/features/plans/domain/repositories/plan_repository.dart';
import 'package:injectable/injectable.dart';

class SwitchPlanParams {
  const SwitchPlanParams({
    required this.planType,
    required this.monthlyBudget,
    required this.currency,
  });
  final PlanType planType;
  final double monthlyBudget;
  final String currency;
}

@injectable
class SwitchPlan implements UseCase<UserPlanEntity, SwitchPlanParams> {
  const SwitchPlan(this._repository);
  final PlanRepository _repository;

  @override
  Future<UserPlanEntity> call(SwitchPlanParams params) =>
      _repository.createPlan(
        planType: params.planType,
        monthlyBudget: params.monthlyBudget,
        currency: params.currency,
      );
}
