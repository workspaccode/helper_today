import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateOrder implements UseCase<void, OrderEntity> {
  const UpdateOrder(this._repository);
  final OrderRepository _repository;

  @override
  Future<void> call(OrderEntity params) => _repository.update(params);
}
