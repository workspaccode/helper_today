import 'package:equatable/equatable.dart';
import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_filter.dart';

class SmsTrackerState extends Equatable {
  final List<SmsRecordEntity> records;
  final bool hasPermission;
  final bool isLoading;
  final bool isListening;
  final String? error;
  final SmsFilter filter;
  final SmsRecordEntity? selectedRecord;

  const SmsTrackerState({
    this.records = const [],
    this.hasPermission = false,
    this.isLoading = false,
    this.isListening = false,
    this.error,
    this.filter = SmsFilter.all,
    this.selectedRecord,
  });

  SmsTrackerState copyWith({
    List<SmsRecordEntity>? records,
    bool? hasPermission,
    bool? isLoading,
    bool? isListening,
    String? error,
    SmsFilter? filter,
    SmsRecordEntity? selectedRecord,
    bool clearError = false,
    bool clearSelected = false,
  }) {
    return SmsTrackerState(
      records: records ?? this.records,
      hasPermission: hasPermission ?? this.hasPermission,
      isLoading: isLoading ?? this.isLoading,
      isListening: isListening ?? this.isListening,
      error: clearError ? null : error ?? this.error,
      filter: filter ?? this.filter,
      selectedRecord:
          clearSelected ? null : selectedRecord ?? this.selectedRecord,
    );
  }

  List<SmsRecordEntity> get filteredRecords {
    switch (filter) {
      case SmsFilter.linked:
        return records.where((r) => r.isLinked).toList();
      case SmsFilter.unlinked:
        return records.where((r) => !r.isLinked).toList();
      case SmsFilter.all:
        return records;
    }
  }

  int get linkedCount => records.where((r) => r.isLinked).length;
  int get unlinkedCount => records.where((r) => !r.isLinked).length;

  @override
  List<Object?> get props => [
        records,
        hasPermission,
        isLoading,
        isListening,
        error,
        filter,
        selectedRecord,
      ];
}
