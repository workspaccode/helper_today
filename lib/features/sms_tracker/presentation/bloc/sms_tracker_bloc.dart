import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/core/platform/sms_listener_service.dart';
import 'package:helper_today/core/platform/sms_permission_service.dart';
import 'package:helper_today/core/services/sms_auto_link_service.dart';
import 'package:helper_today/features/invoices/domain/entities/invoice_entity.dart';
import 'package:helper_today/features/invoices/domain/repositories/invoice_repository.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:helper_today/features/sms_tracker/domain/repositories/sms_repository.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_event.dart';
import 'package:helper_today/features/sms_tracker/presentation/bloc/sms_tracker_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class SmsTrackerBloc extends Bloc<SmsTrackerEvent, SmsTrackerState> {
  final SmsRepository _repository;
  final SmsPermissionService _permissionService;
  final SmsListenerService _listenerService;
  final InvoiceRepository _invoiceRepository;
  final OrderRepository _orderRepository;
  final SmsAutoLinkService _autoLinkService;

  StreamSubscription? _smsSubscription;
  StreamSubscription? _recordsSubscription;

  SmsTrackerBloc(
    this._repository,
    this._permissionService,
    this._listenerService,
    this._invoiceRepository,
    this._orderRepository,
    this._autoLinkService,
  ) : super(const SmsTrackerState()) {
    on<SmsTrackerStarted>(_onStarted);
    on<SmsPermissionRequested>(_onPermissionRequested);
    on<SmsPermissionChecked>(_onPermissionChecked);
    on<SmsInboxSynced>(_onInboxSynced);
    on<SmsListeningStarted>(_onListeningStarted);
    on<SmsListeningStopped>(_onListeningStopped);
    on<SmsRecordSelected>(_onRecordSelected);
    on<SmsLinkedToOrder>(_onLinkedToOrder);
    on<SmsRecordDeleted>(_onRecordDeleted);
    on<SmsFilterChanged>(_onFilterChanged);
    on<AutoLinkFindMatches>(_onAutoLinkFindMatches);
    on<AutoLinkExecuteAll>(_onAutoLinkExecuteAll);
    on<AutoLinkExecuteMatch>(_onAutoLinkExecuteMatch);
    on<AutoLinkClearMatches>(_onAutoLinkClearMatches);
  }

  Future<void> _onStarted(
    SmsTrackerStarted event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    // Check permission first
    final hasPermission = await _permissionService.hasPermission();
    emit(state.copyWith(hasPermission: hasPermission, isLoading: false));

    if (hasPermission) {
      // Use emit.forEach to properly handle the stream within the event handler
      await emit.forEach(
        _repository.watchAll(),
        onData: (records) => state.copyWith(records: records),
        onError: (error, stackTrace) => state.copyWith(error: error.toString()),
      );
    }
  }

  Future<void> _onPermissionRequested(
    SmsPermissionRequested event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final granted = await _permissionService.requestPermission();
    emit(state.copyWith(
      hasPermission: granted,
      isLoading: false,
      error: granted ? null : 'Permission denied',
    ));

    if (granted) {
      add(const SmsTrackerStarted());
    }
  }

  Future<void> _onPermissionChecked(
    SmsPermissionChecked event,
    Emitter<SmsTrackerState> emit,
  ) async {
    final hasPermission = await _permissionService.hasPermission();
    emit(state.copyWith(hasPermission: hasPermission));
  }

  Future<void> _onInboxSynced(
    SmsInboxSynced event,
    Emitter<SmsTrackerState> emit,
  ) async {
    if (!state.hasPermission) {
      emit(state.copyWith(error: 'SMS permission required'));
      return;
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      await _repository.syncInbox(limit: event.limit);
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onListeningStarted(
    SmsListeningStarted event,
    Emitter<SmsTrackerState> emit,
  ) async {
    if (!state.hasPermission) {
      emit(state.copyWith(error: 'SMS permission required'));
      return;
    }

    emit(state.copyWith(isListening: true));
    await _listenerService.startListening();

    // Subscribe to incoming messages
    await _smsSubscription?.cancel();
    _smsSubscription = _listenerService.incomingMessages.listen(
      (sms) async {
        // Save incoming parsed SMS
        // Note: This would need to be converted to SmsRecordEntity first
      },
      onError: (e) => emit(state.copyWith(error: e.toString())),
    );
  }

  Future<void> _onListeningStopped(
    SmsListeningStopped event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isListening: false));
    await _smsSubscription?.cancel();
    await _listenerService.stopListening();
  }

  void _onRecordSelected(
    SmsRecordSelected event,
    Emitter<SmsTrackerState> emit,
  ) {
    emit(state.copyWith(selectedRecord: event.record));
  }

  Future<void> _onLinkedToOrder(
    SmsLinkedToOrder event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      // Mark SMS as linked
      await _repository.markLinked(event.smsId, event.orderId);

      // Auto-generate invoice for the order
      await _createInvoiceForOrder(event.orderId, event.smsId, emit);

      emit(state.copyWith(
        isLoading: false,
        clearSelected: true,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _createInvoiceForOrder(
      int orderId, int smsId, Emitter<SmsTrackerState> emit) async {
    try {
      // Get order details
      final order = await _orderRepository.getById(orderId);
      if (order == null) {
        emit(state.copyWith(isLoading: false, error: 'Order not found'));
        return;
      }

      // Check if invoice already exists for this order
      final existingInvoice = await _invoiceRepository.getByOrderId(orderId);
      if (existingInvoice != null) {
        emit(state.copyWith(
            isLoading: false, error: 'Invoice already exists for this order'));
        return;
      }

      // Get SMS details for proof
      final smsRecords = await _repository.syncInbox(limit: 1000);
      final sms = smsRecords.firstWhere((s) => s.id == smsId);

      // Generate invoice number: INV-YYYYMM-0001
      final now = DateTime.now();
      final count = await _invoiceRepository.countByMonth(now.year, now.month);
      final invoiceNumber =
          'INV-${now.year}${now.month.toString().padLeft(2, '0')}-${(count + 1).toString().padLeft(4, '0')}';

      // Create invoice
      final invoice = InvoiceEntity(
        id: 0,
        orderId: orderId,
        invoiceNumber: invoiceNumber,
        totalAmount: order.amount,
        currency: order.currency,
        createdAt: DateTime.now(),
        smsProof: sms.body,
      );

      await _invoiceRepository.createInvoice(invoice);
    } catch (e) {
      // Log error but don't fail the link operation
      emit(state.copyWith(error: 'Linked but invoice creation failed: $e'));
    }
  }

  Future<void> _onRecordDeleted(
    SmsRecordDeleted event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _repository.delete(event.id);
      emit(state.copyWith(isLoading: false, clearSelected: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _onFilterChanged(
    SmsFilterChanged event,
    Emitter<SmsTrackerState> emit,
  ) {
    emit(state.copyWith(filter: event.filter));
  }

  Future<void> _onAutoLinkFindMatches(
    AutoLinkFindMatches event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final matches = await _autoLinkService.findPotentialMatches();

      emit(state.copyWith(
        isLoading: false,
        autoLinkMatches: matches,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'فشل البحث عن تطابقات: $e',
      ));
    }
  }

  Future<void> _onAutoLinkExecuteAll(
    AutoLinkExecuteAll event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final result = await _autoLinkService.autoLinkAll(
        onlyHighConfidence: event.onlyHighConfidence,
      );

      emit(state.copyWith(
        isLoading: false,
        autoLinkResult: result,
        autoLinkMatches: [],
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'فشل الربط التلقائي: $e',
      ));
    }
  }

  Future<void> _onAutoLinkExecuteMatch(
    AutoLinkExecuteMatch event,
    Emitter<SmsTrackerState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      await _autoLinkService.linkSmsToOrder(
        event.match.smsId,
        event.match.orderId,
      );

      final updatedMatches =
          state.autoLinkMatches.where((m) => m != event.match).toList();

      emit(state.copyWith(
        isLoading: false,
        autoLinkMatches: updatedMatches,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'فشل ربط الرسالة: $e',
      ));
    }
  }

  void _onAutoLinkClearMatches(
    AutoLinkClearMatches event,
    Emitter<SmsTrackerState> emit,
  ) {
    emit(state.copyWith(clearAutoLink: true));
  }

  @override
  Future<void> close() {
    _smsSubscription?.cancel();
    _recordsSubscription?.cancel();
    return super.close();
  }
}
