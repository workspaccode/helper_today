import 'package:drift/drift.dart';
import 'package:helper_today/database/daos/orders_dao.dart';
import 'package:helper_today/database/tables/orders_table.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._dao);
  final OrdersDao _dao;

  @override
  Stream<List<OrderEntity>> watchAll({OrderFilter? filter}) =>
      _dao.watchAll().map((rows) => _applyFilter(rows, filter));

  @override
  Stream<List<OrderEntity>> watchByStatus(OrderStatus status) =>
      _dao.watchByStatus(status.name).map((rows) => rows.map(_fromRow).toList());

  @override
  Stream<List<OrderEntity>> watchOverdue() =>
      _dao.watchOverdue().map((rows) => rows.map(_fromRow).toList());

  @override
  Future<List<OrderEntity>> getAll({OrderFilter? filter}) async {
    final rows = await _dao.watchAll().first;
    return _applyFilter(rows, filter);
  }

  @override
  Future<OrderEntity?> getById(int id) async {
    final row = await _dao.getById(id);
    return row != null ? _fromRow(row) : null;
  }

  @override
  Future<List<OrderEntity>> getByMonth(int year, int month) async {
    final rows = await _dao.getByMonth(year, month);
    return rows.map(_fromRow).toList();
  }

  @override
  Future<int> create(OrderEntity order) => _dao.insertOrder(
        OrdersTableCompanion.insert(
          title: order.title,
          amount: order.amount,
          currency: Value(order.currency),
          dueDate: order.dueDate,
          status: Value(order.status.name),
          categoryId: Value(order.categoryId),
          planType: Value(order.planType.name),
          notes: Value(order.notes),
          createdAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ),
      );

  @override
  Future<void> update(OrderEntity order) => _dao.updateOrder(
        OrdersTableCompanion(
          id: Value(order.id),
          title: Value(order.title),
          amount: Value(order.amount),
          currency: Value(order.currency),
          dueDate: Value(order.dueDate),
          status: Value(order.status.name),
          categoryId: Value(order.categoryId),
          smsId: Value(order.smsId),
          planType: Value(order.planType.name),
          notes: Value(order.notes),
          updatedAt: Value(DateTime.now()),
        ),
      );

  @override
  Future<void> updateStatus(int id, OrderStatus status) =>
      _dao.updateStatus(id, status.name);

  @override
  Future<void> linkSms(int orderId, int smsId) =>
      _dao.linkSms(orderId, smsId);

  @override
  Future<void> delete(int id) => _dao.deleteOrder(id);

  @override
  Future<int> batchUpdateOverdue() => _dao.batchUpdateOverdue();

  List<OrderEntity> _applyFilter(List<OrderRow> rows, OrderFilter? filter) {
    var entities = rows.map(_fromRow).toList();
    if (filter == null) return entities;

    if (filter.status != null) {
      entities = entities.where((e) => e.status == filter.status).toList();
    }
    if (filter.categoryId != null) {
      entities = entities
          .where((e) => e.categoryId == filter.categoryId)
          .toList();
    }
    if (filter.planType != null) {
      entities =
          entities.where((e) => e.planType == filter.planType).toList();
    }
    if (filter.searchQuery != null && filter.searchQuery!.isNotEmpty) {
      final q = filter.searchQuery!.toLowerCase();
      entities = entities
          .where((e) => e.title.toLowerCase().contains(q))
          .toList();
    }
    return entities;
  }

  static OrderEntity _fromRow(OrderRow row) => OrderEntity(
        id: row.id,
        title: row.title,
        amount: row.amount,
        currency: row.currency,
        dueDate: row.dueDate,
        status: OrderStatus.values.firstWhere(
          (s) => s.name == row.status,
          orElse: () => OrderStatus.pending,
        ),
        planType: PlanType.values.firstWhere(
          (p) => p.name == row.planType,
          orElse: () => PlanType.normal,
        ),
        categoryId: row.categoryId,
        smsId: row.smsId,
        notes: row.notes,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );
}
