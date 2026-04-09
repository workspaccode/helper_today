import 'package:equatable/equatable.dart';
import 'package:helper_today/features/categories/domain/entities/category_entity.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();
  @override
  List<Object?> get props => [];
}

class OrdersLoadRequested extends OrdersEvent {
  const OrdersLoadRequested({this.filter});
  final OrderFilter? filter;
  @override
  List<Object?> get props => [filter];
}

class OrdersFilterChanged extends OrdersEvent {
  const OrdersFilterChanged(this.filter);
  final OrderFilter filter;
  @override
  List<Object?> get props => [filter];
}

class OrderDeleteRequested extends OrdersEvent {
  const OrderDeleteRequested(this.id);
  final int id;
  @override
  List<Object?> get props => [id];
}

class OrderStatusUpdateRequested extends OrdersEvent {
  const OrderStatusUpdateRequested({required this.id, required this.status});
  final int id;
  final OrderStatus status;
  @override
  List<Object?> get props => [id, status];
}

class OrdersOverdueCheckRequested extends OrdersEvent {
  const OrdersOverdueCheckRequested();
}
