import 'package:equatable/equatable.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';
import 'package:helper_today/features/sms_tracker/domain/entities/sms_record_entity.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_filter.dart';

abstract class SmsTrackerEvent extends Equatable {
  const SmsTrackerEvent();

  @override
  List<Object?> get props => [];
}

/// Initial load event
class SmsTrackerStarted extends SmsTrackerEvent {
  const SmsTrackerStarted();
}

/// Request SMS permission
class SmsPermissionRequested extends SmsTrackerEvent {
  const SmsPermissionRequested();
}

/// Check permission status
class SmsPermissionChecked extends SmsTrackerEvent {
  const SmsPermissionChecked();
}

/// Sync SMS inbox from device
class SmsInboxSynced extends SmsTrackerEvent {
  const SmsInboxSynced({this.limit = 100});
  final int limit;

  @override
  List<Object?> get props => [limit];
}

/// Start listening to incoming SMS
class SmsListeningStarted extends SmsTrackerEvent {
  const SmsListeningStarted();
}

/// Stop listening to incoming SMS
class SmsListeningStopped extends SmsTrackerEvent {
  const SmsListeningStopped();
}

/// Select/unselect an SMS record
class SmsRecordSelected extends SmsTrackerEvent {
  const SmsRecordSelected(this.record);
  final SmsRecordEntity record;

  @override
  List<Object?> get props => [record];
}

/// Link SMS to an order
class SmsLinkedToOrder extends SmsTrackerEvent {
  const SmsLinkedToOrder({
    required this.smsId,
    required this.orderId,
  });
  final int smsId;
  final int orderId;

  @override
  List<Object?> get props => [smsId, orderId];
}

/// Delete an SMS record
class SmsRecordDeleted extends SmsTrackerEvent {
  const SmsRecordDeleted(this.id);
  final int id;

  @override
  List<Object?> get props => [id];
}

/// Filter changed
class SmsFilterChanged extends SmsTrackerEvent {
  const SmsFilterChanged(this.filter);
  final SmsFilter filter;

  @override
  List<Object?> get props => [filter];
}

/// Find potential auto-link matches
class AutoLinkFindMatches extends SmsTrackerEvent {
  const AutoLinkFindMatches();
}

/// Run auto-linking for all high-confidence matches
class AutoLinkExecuteAll extends SmsTrackerEvent {
  const AutoLinkExecuteAll({this.onlyHighConfidence = true});

  final bool onlyHighConfidence;

  @override
  List<Object?> get props => [onlyHighConfidence];
}

/// Link a specific match
class AutoLinkExecuteMatch extends SmsTrackerEvent {
  const AutoLinkExecuteMatch(this.match);

  final AutoLinkMatch match;

  @override
  List<Object?> get props => [match];
}

/// Clear auto-link matches
class AutoLinkClearMatches extends SmsTrackerEvent {
  const AutoLinkClearMatches();
}
