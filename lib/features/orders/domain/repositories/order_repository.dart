import 'package:helper_today/features/orders/domain/entities/order_entity.dart';

class OrderFilter {
  const OrderFilter({
    this.status,
    this.categoryId,
    this.frequency,
    this.searchQuery,
    this.dateFrom,
    this.dateTo,
  });

  final OrderStatus? status;
  final int? categoryId;
  final Frequency? frequency;
  final String? searchQuery;
  final DateTime? dateFrom;
  final DateTime? dateTo;

  OrderFilter copyWith({
    OrderStatus? status,
    int? categoryId,
    Frequency? frequency,
    String? searchQuery,
    DateTime? dateFrom,
    DateTime? dateTo,
  }) =>
      OrderFilter(
        status: status ?? this.status,
        categoryId: categoryId ?? this.categoryId,
        frequency: frequency ?? this.frequency,
        searchQuery: searchQuery ?? this.searchQuery,
        dateFrom: dateFrom ?? this.dateFrom,
        dateTo: dateTo ?? this.dateTo,
      );
}

abstract class OrderRepository {
  Stream<List<OrderEntity>> watchAll({OrderFilter? filter});
  Stream<List<OrderEntity>> watchByStatus(OrderStatus status);
  Stream<List<OrderEntity>> watchOverdue();
  Future<List<OrderEntity>> getAll({OrderFilter? filter});
  Future<OrderEntity?> getById(int id);
  Future<List<OrderEntity>> getByMonth(int year, int month);
  Future<int> create(OrderEntity order);
  Future<void> update(OrderEntity order);
  Future<void> updateStatus(int id, OrderStatus status);
  Future<void> delete(int id);
  Future<int> batchUpdateOverdue();
}
