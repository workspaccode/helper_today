import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

class UpdateOrderStatusParams {
  const UpdateOrderStatusParams({required this.id, required this.status});
  final int id;
  final OrderStatus status;
}

@injectable
class UpdateOrderStatus implements UseCase<void, UpdateOrderStatusParams> {
  const UpdateOrderStatus(this._repository);
  final OrderRepository _repository;

  @override
  Future<void> call(UpdateOrderStatusParams params) =>
      _repository.updateStatus(params.id, params.status);
}
