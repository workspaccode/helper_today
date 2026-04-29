import 'package:drift/drift.dart';
import 'package:helper_today/database/daos/plans_dao.dart';
import 'package:helper_today/features/plans/data/models/user_plan_model.dart';
import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';
import 'package:helper_today/features/plans/domain/repositories/plan_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: PlanRepository)
class PlanRepositoryImpl implements PlanRepository {
  const PlanRepositoryImpl(this._dao);
  final PlansDao _dao;

  @override
  Stream<UserPlanEntity?> watchActivePlan() =>
      _dao.watchActivePlan().map((row) => row != null
          ? UserPlanModel.fromRow(row)
          : null);

  @override
  Future<UserPlanEntity?> getActivePlan() async {
    final row = await _dao.getActivePlan();
    return row != null ? UserPlanModel.fromRow(row) : null;
  }

  @override
  Future<List<UserPlanEntity>> getAllPlans() async {
    final rows = await _dao.getAll();
    return rows.map(UserPlanModel.fromRow).toList();
  }

  @override
  Future<UserPlanEntity> createPlan({
    required PlanType planType,
    required double monthlyBudget,
    required String currency,
  }) async {
    final companion = UserPlanModel.toInsertCompanion(
      planType: planType.name,
      monthlyBudget: monthlyBudget,
      currency: currency,
      startDate: DateTime.now(),
      isActive: true,
    );

    // Deactivate all existing
    await _dao.setActivePlan(-1);

    final id = await _dao.insertPlan(companion);
    await _dao.setActivePlan(id);

    final row = await _dao.getActivePlan();
    if (row == null) throw StateError('Failed to retrieve created plan');
    return UserPlanModel.fromRow(row);
  }

  @override
  Future<void> setActivePlan(int id) => _dao.setActivePlan(id);

  @override
  Future<void> updateBudget(int id, double budget) async {
    final row = await _dao.getActivePlan();
    if (row == null) return;
    await _dao.updatePlan(
      UserPlansTableCompanion(
        id: Value(id),
        monthlyBudget: Value(budget),
      ),
    );
  }

  @override
  Future<void> deletePlan(int id) => _dao.deletePlan(id);
}
