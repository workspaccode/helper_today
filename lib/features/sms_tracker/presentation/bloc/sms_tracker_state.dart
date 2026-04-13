import 'package:equatable/equatable.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';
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
  final List<AutoLinkMatch> autoLinkMatches;
  final AutoLinkResult? autoLinkResult;

  const SmsTrackerState({
    this.records = const [],
    this.hasPermission = false,
    this.isLoading = false,
    this.isListening = false,
    this.error,
    this.filter = SmsFilter.all,
    this.selectedRecord,
    this.autoLinkMatches = const [],
    this.autoLinkResult,
  });

  SmsTrackerState copyWith({
    List<SmsRecordEntity>? records,
    bool? hasPermission,
    bool? isLoading,
    bool? isListening,
    String? error,
    SmsFilter? filter,
    SmsRecordEntity? selectedRecord,
    List<AutoLinkMatch>? autoLinkMatches,
    AutoLinkResult? autoLinkResult,
    bool clearError = false,
    bool clearSelected = false,
    bool clearAutoLink = false,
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
      autoLinkMatches:
          clearAutoLink ? const [] : autoLinkMatches ?? this.autoLinkMatches,
      autoLinkResult:
          clearAutoLink ? null : autoLinkResult ?? this.autoLinkResult,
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

  int get highConfidenceMatchCount =>
      autoLinkMatches.where((m) => m.isHighConfidence).length;
  int get mediumConfidenceMatchCount =>
      autoLinkMatches.where((m) => m.isMediumConfidence).length;

  @override
  List<Object?> get props => [
        records,
        hasPermission,
        isLoading,
        isListening,
        error,
        filter,
        selectedRecord,
        autoLinkMatches,
        autoLinkResult,
      ];
}
