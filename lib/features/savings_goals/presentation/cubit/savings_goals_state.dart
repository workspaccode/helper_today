part of 'savings_goals_cubit.dart';

class SavingsGoalsState {
  final bool isLoading;
  final List<SavingsGoalRow> activeGoals;
  final List<SavingsGoalRow> completedGoals;
  final double totalSavings;
  final double totalTarget;
  final double overallProgress;
  final String? error;

  const SavingsGoalsState({
    this.isLoading = false,
    this.activeGoals = const [],
    this.completedGoals = const [],
    this.totalSavings = 0,
    this.totalTarget = 0,
    this.overallProgress = 0,
    this.error,
  });

  SavingsGoalsState copyWith({
    bool? isLoading,
    List<SavingsGoalRow>? activeGoals,
    List<SavingsGoalRow>? completedGoals,
    double? totalSavings,
    double? totalTarget,
    double? overallProgress,
    String? error,
  }) {
    return SavingsGoalsState(
      isLoading: isLoading ?? this.isLoading,
      activeGoals: activeGoals ?? this.activeGoals,
      completedGoals: completedGoals ?? this.completedGoals,
      totalSavings: totalSavings ?? this.totalSavings,
      totalTarget: totalTarget ?? this.totalTarget,
      overallProgress: overallProgress ?? this.overallProgress,
      error: error,
    );
  }

  List<Object?> get props => [
        isLoading,
        activeGoals,
        completedGoals,
        totalSavings,
        totalTarget,
        overallProgress,
        error,
      ];
}
