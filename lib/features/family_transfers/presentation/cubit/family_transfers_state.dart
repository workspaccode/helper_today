part of 'family_transfers_cubit.dart';

class FamilyTransfersState extends Equatable {
  final bool isLoading;
  final List<FamilyTransferRow> transfers;
  final double totalSar;
  final double totalEgp;
  final double totalUsd;
  final int? selectedYear;
  final double? yearlyTotal;
  final String? error;

  const FamilyTransfersState({
    this.isLoading = false,
    this.transfers = const [],
    this.totalSar = 0,
    this.totalEgp = 0,
    this.totalUsd = 0,
    this.selectedYear,
    this.yearlyTotal,
    this.error,
  });

  FamilyTransfersState copyWith({
    bool? isLoading,
    List<FamilyTransferRow>? transfers,
    double? totalSar,
    double? totalEgp,
    double? totalUsd,
    int? selectedYear,
    double? yearlyTotal,
    String? error,
  }) {
    return FamilyTransfersState(
      isLoading: isLoading ?? this.isLoading,
      transfers: transfers ?? this.transfers,
      totalSar: totalSar ?? this.totalSar,
      totalEgp: totalEgp ?? this.totalEgp,
      totalUsd: totalUsd ?? this.totalUsd,
      selectedYear: selectedYear ?? this.selectedYear,
      yearlyTotal: yearlyTotal ?? this.yearlyTotal,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        transfers,
        totalSar,
        totalEgp,
        totalUsd,
        selectedYear,
        yearlyTotal,
        error,
      ];
}
