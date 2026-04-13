import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:drift/drift.dart';
import 'package:helper_today/database/app_database.dart';
import 'package:helper_today/database/daos/savings_goals_dao.dart';

part 'savings_goals_state.dart';

class SavingsGoalsCubit extends Cubit<SavingsGoalsState> {
  final SavingsGoalsDao _dao;

  SavingsGoalsCubit(this._dao) : super(const SavingsGoalsState());

  Future<void> loadGoals() async {
    emit(state.copyWith(isLoading: true));

    try {
      final active = await _dao.getActive();
      final completed = await _dao
          .getAll()
          .then((list) => list.where((g) => g.status == 'completed').toList());
      final totalSavings = await _dao.getTotalSavings();
      final totalTarget = await _dao.getTotalTargetAmount();
      final overallProgress = await _dao.getOverallProgress();

      emit(state.copyWith(
        isLoading: false,
        activeGoals: active,
        completedGoals: completed,
        totalSavings: totalSavings,
        totalTarget: totalTarget,
        overallProgress: overallProgress,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> addGoal({
    required String title,
    String? description,
    required double targetAmount,
    String currency = 'SAR',
    DateTime? targetDate,
  }) async {
    emit(state.copyWith(isLoading: true));

    try {
      await _dao.insert(SavingsGoalsTableCompanion(
        title: Value(title),
        description: Value(description),
        targetAmount: Value(targetAmount),
        currency: Value(currency),
        targetDate: Value(targetDate),
      ));

      await loadGoals();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> addSavings(int goalId, double amount) async {
    try {
      await _dao.addToCurrentAmount(goalId, amount);
      await loadGoals();
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> withdraw(int goalId, double amount) async {
    try {
      await _dao.withdrawFromGoal(goalId, amount);
      await loadGoals();
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> deleteGoal(int id) async {
    emit(state.copyWith(isLoading: true));

    try {
      await _dao.deleteEntry(id);
      await loadGoals();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
