import 'package:equatable/equatable.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';

class OrderStats extends Equatable {
  const OrderStats({
    required this.total,
    required this.paid,
    required this.pending,
    required this.overdue,
    required this.totalAmount,
  });
  final int total;
  final int paid;
  final int pending;
  final int overdue;
  final double totalAmount;

  @override
  List<Object?> get props => [total, paid, pending, overdue, totalAmount];
}

sealed class OrdersState extends Equatable {
  const OrdersState();
  @override
  List<Object?> get props => [];
}

class OrdersInitial extends OrdersState {
  const OrdersInitial();
}

class OrdersLoading extends OrdersState {
  const OrdersLoading();
}

class OrdersLoaded extends OrdersState {
  const OrdersLoaded({
    required this.orders,
    required this.stats,
    this.filter,
  });
  final List<OrderEntity> orders;
  final OrderStats stats;
  final OrderFilter? filter;

  @override
  List<Object?> get props => [orders, stats, filter];
}

class OrdersError extends OrdersState {
  const OrdersError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
