import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/tables/savings_goals_table.dart';

part 'savings_goals_dao.g.dart';

@DriftAccessor(tables: [SavingsGoalsTable])
class SavingsGoalsDao extends DatabaseAccessor<AppDatabase>
    with _$SavingsGoalsDaoMixin {
  SavingsGoalsDao(super.db);

  Stream<List<SavingsGoalRow>> watchAll() => (select(savingsGoalsTable)
        ..orderBy([(t) => OrderingTerm.asc(t.targetDate)]))
      .watch();

  Stream<List<SavingsGoalRow>> watchActive() => (select(savingsGoalsTable)
        ..where((t) => t.status.equals('active'))
        ..orderBy([(t) => OrderingTerm.asc(t.targetDate)]))
      .watch();

  Stream<List<SavingsGoalRow>> watchCompleted() => (select(savingsGoalsTable)
        ..where((t) => t.status.equals('completed'))
        ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
      .watch();

  Future<List<SavingsGoalRow>> getAll() => (select(savingsGoalsTable)
        ..orderBy([(t) => OrderingTerm.asc(t.targetDate)]))
      .get();

  Future<List<SavingsGoalRow>> getActive() => (select(savingsGoalsTable)
        ..where((t) => t.status.equals('active'))
        ..orderBy([(t) => OrderingTerm.asc(t.targetDate)]))
      .get();

  Future<SavingsGoalRow?> getById(int id) =>
      (select(savingsGoalsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insert(SavingsGoalsTableCompanion entry) =>
      into(savingsGoalsTable).insert(entry);

  Future<void> updateEntry(int id, SavingsGoalsTableCompanion entry) =>
      (update(savingsGoalsTable)..where((t) => t.id.equals(id))).write(entry);

  Future<void> addToCurrentAmount(int id, double amount) async {
    final goal = await getById(id);
    if (goal != null) {
      final newAmount = goal.currentAmount + amount;
      final newStatus = newAmount >= goal.targetAmount ? 'completed' : 'active';

      await (update(savingsGoalsTable)..where((t) => t.id.equals(id))).write(
        SavingsGoalsTableCompanion(
          currentAmount: Value(newAmount),
          status: Value(newStatus),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }
  }

  Future<void> withdrawFromGoal(int id, double amount) async {
    final goal = await getById(id);
    if (goal != null) {
      final newAmount =
          (goal.currentAmount - amount).clamp(0.0, goal.targetAmount);
      await (update(savingsGoalsTable)..where((t) => t.id.equals(id))).write(
        SavingsGoalsTableCompanion(
          currentAmount: Value(newAmount),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }
  }

  Future<void> updateStatus(int id, String status) =>
      (update(savingsGoalsTable)..where((t) => t.id.equals(id))).write(
        SavingsGoalsTableCompanion(
          status: Value(status),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<void> deleteEntry(int id) =>
      (delete(savingsGoalsTable)..where((t) => t.id.equals(id))).go();

  Future<double> getTotalSavings() async {
    final goals = await getActive();
    double total = 0;
    for (final goal in goals) {
      total += goal.currentAmount;
    }
    return total;
  }

  Future<double> getTotalTargetAmount() async {
    final goals = await getActive();
    double total = 0;
    for (final goal in goals) {
      total += goal.targetAmount;
    }
    return total;
  }

  Future<double> getOverallProgress() async {
    final total = await getTotalTargetAmount();
    if (total == 0) return 0;
    final current = await getTotalSavings();
    return (current / total) * 100;
  }

  Future<List<SavingsGoalRow>> getGoalsNeedingNotification() async {
    final goals = await getActive();
    return goals.where((goal) {
      if (!goal.notifyOnProgress) return false;
      final progress = goal.targetAmount > 0
          ? (goal.currentAmount / goal.targetAmount) * 100
          : 0.0;
      return progress >= goal.notifyPercentage;
    }).toList();
  }
}
