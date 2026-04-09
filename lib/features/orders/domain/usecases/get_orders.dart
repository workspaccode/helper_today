import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOrders implements UseCase<List<OrderEntity>, OrderFilter?> {
  const GetOrders(this._repository);
  final OrderRepository _repository;

  @override
  Future<List<OrderEntity>> call(OrderFilter? params) =>
      _repository.getAll(filter: params);

  Stream<List<OrderEntity>> watch({OrderFilter? filter}) =>
      _repository.watchAll(filter: filter);
}
