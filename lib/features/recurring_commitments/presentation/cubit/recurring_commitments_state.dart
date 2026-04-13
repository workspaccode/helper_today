part of 'recurring_commitments_cubit.dart';

class RecurringCommitmentsState {
  final bool isLoading;
  final List<RecurringCommitmentRow> allCommitments;
  final List<RecurringCommitmentRow> activeCommitments;
  final List<RecurringCommitmentRow> upcomingCommitments;
  final double monthlyTotal;
  final String? error;

  const RecurringCommitmentsState({
    this.isLoading = false,
    this.allCommitments = const [],
    this.activeCommitments = const [],
    this.upcomingCommitments = const [],
    this.monthlyTotal = 0,
    this.error,
  });

  RecurringCommitmentsState copyWith({
    bool? isLoading,
    List<RecurringCommitmentRow>? allCommitments,
    List<RecurringCommitmentRow>? activeCommitments,
    List<RecurringCommitmentRow>? upcomingCommitments,
    double? monthlyTotal,
    String? error,
  }) {
    return RecurringCommitmentsState(
      isLoading: isLoading ?? this.isLoading,
      allCommitments: allCommitments ?? this.allCommitments,
      activeCommitments: activeCommitments ?? this.activeCommitments,
      upcomingCommitments: upcomingCommitments ?? this.upcomingCommitments,
      monthlyTotal: monthlyTotal ?? this.monthlyTotal,
      error: error,
    );
  }

  List<Object?> get props => [
        isLoading,
        allCommitments,
        activeCommitments,
        upcomingCommitments,
        monthlyTotal,
        error,
      ];
}
