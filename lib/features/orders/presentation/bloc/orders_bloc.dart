import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:helper_today/features/orders/domain/usecases/delete_order.dart';
import 'package:helper_today/features/orders/domain/usecases/get_orders.dart';
import 'package:helper_today/features/orders/domain/usecases/update_order_status.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_event.dart';
import 'package:helper_today/features/orders/presentation/bloc/orders_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc(
    this._getOrders,
    this._deleteOrder,
    this._updateOrderStatus,
  ) : super(const OrdersInitial()) {
    on<OrdersLoadRequested>(_onLoad);
    on<OrdersFilterChanged>(_onFilterChanged);
    on<OrderDeleteRequested>(_onDelete);
    on<OrderStatusUpdateRequested>(_onStatusUpdate);
    on<OrdersOverdueCheckRequested>(_onOverdueCheck);
  }

  final GetOrders _getOrders;
  final DeleteOrder _deleteOrder;
  final UpdateOrderStatus _updateOrderStatus;

  StreamSubscription<List<OrderEntity>>? _subscription;
  OrderFilter? _currentFilter;

  Future<void> _onLoad(
    OrdersLoadRequested event,
    Emitter<OrdersState> emit,
  ) async {
    emit(const OrdersLoading());
    _currentFilter = event.filter;

    await _subscription?.cancel();
    await emit.forEach<List<OrderEntity>>(
      _getOrders.watch(filter: _currentFilter),
      onData: (orders) => OrdersLoaded(
        orders: orders,
        stats: _computeStats(orders),
        filter: _currentFilter,
      ),
      onError: (e, _) => OrdersError(e.toString()),
    );
  }

  Future<void> _onFilterChanged(
    OrdersFilterChanged event,
    Emitter<OrdersState> emit,
  ) async {
    _currentFilter = event.filter;
    add(OrdersLoadRequested(filter: _currentFilter));
  }

  Future<void> _onDelete(
    OrderDeleteRequested event,
    Emitter<OrdersState> emit,
  ) async {
    try {
      await _deleteOrder(event.id);
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }

  Future<void> _onStatusUpdate(
    OrderStatusUpdateRequested event,
    Emitter<OrdersState> emit,
  ) async {
    try {
      await _updateOrderStatus(
        UpdateOrderStatusParams(id: event.id, status: event.status),
      );
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }

  Future<void> _onOverdueCheck(
    OrdersOverdueCheckRequested event,
    Emitter<OrdersState> emit,
  ) async {
    // Trigger via repository - the stream will update automatically
  }

  OrderStats _computeStats(List<OrderEntity> orders) {
    final paid = orders.where((o) => o.isPaid).toList();
    final pending = orders.where((o) => o.isPending).toList();
    final overdue = orders.where((o) => o.isOverdue).toList();
    return OrderStats(
      total: orders.length,
      paid: paid.length,
      pending: pending.length,
      overdue: overdue.length,
      totalAmount: orders.fold(0.0, (sum, o) => sum + o.amount),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
