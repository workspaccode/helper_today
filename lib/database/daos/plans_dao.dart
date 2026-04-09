import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/user_plans_table.dart';

part 'plans_dao.g.dart';

@DriftAccessor(tables: [UserPlansTable])
class PlansDao extends DatabaseAccessor<AppDatabase>
    with _$PlansDaoMixin {
  PlansDao(super.db);

  Stream<UserPlanRow?> watchActivePlan() =>
      (select(userPlansTable)..where((t) => t.isActive.equals(true)))
          .watchSingleOrNull();

  Future<UserPlanRow?> getActivePlan() =>
      (select(userPlansTable)..where((t) => t.isActive.equals(true)))
          .getSingleOrNull();

  Future<List<UserPlanRow>> getAll() => select(userPlansTable).get();

  Future<int> insertPlan(UserPlansTableCompanion entry) =>
      into(userPlansTable).insert(entry);

  Future<void> setActivePlan(int id) async {
    await (update(userPlansTable)).write(
      const UserPlansTableCompanion(isActive: Value(false)),
    );
    await (update(userPlansTable)..where((t) => t.id.equals(id))).write(
      const UserPlansTableCompanion(isActive: Value(true)),
    );
  }

  Future<bool> updatePlan(UserPlansTableCompanion entry) =>
      (update(userPlansTable)).replace(entry);

  Future<int> deletePlan(int id) =>
      (delete(userPlansTable)..where((t) => t.id.equals(id))).go();
}
