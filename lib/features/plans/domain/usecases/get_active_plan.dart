import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';
import 'package:helper_today/features/plans/domain/repositories/plan_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetActivePlan implements UseCase<UserPlanEntity?, NoParams> {
  const GetActivePlan(this._repository);
  final PlanRepository _repository;

  @override
  Future<UserPlanEntity?> call(NoParams params) =>
      _repository.getActivePlan();

  Stream<UserPlanEntity?> watch() => _repository.watchActivePlan();
}
