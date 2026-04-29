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
  Future<void> call(UpdateOrderStatusParams params) async {
    await _repository.updateStatus(params.id, params.status);

    // Auto-create next occurrence for recurring orders when marked as paid
    if (params.status == OrderStatus.paid) {
      final order = await _repository.getById(params.id);
      if (order != null && order.isRecurring) {
        final next = order.copyWith(
          id: 0,
          status: OrderStatus.pending,
          dueDate: order.frequency.nextDueDate(order.dueDate),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await _repository.create(next);
      }
    }
  }
}
