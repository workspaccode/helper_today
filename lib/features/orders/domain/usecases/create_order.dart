import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

class CreateOrderParams {
  const CreateOrderParams({
    required this.title,
    required this.amount,
    required this.currency,
    required this.dueDate,
    required this.frequency,
    this.categoryId,
    this.notes,
  });
  final String title;
  final double amount;
  final String currency;
  final DateTime dueDate;
  final Frequency frequency;
  final int? categoryId;
  final String? notes;
}

@injectable
class CreateOrder implements UseCase<int, CreateOrderParams> {
  const CreateOrder(this._repository);
  final OrderRepository _repository;

  @override
  Future<int> call(CreateOrderParams params) {
    final order = OrderEntity(
      id: 0,
      title: params.title,
      amount: params.amount,
      currency: params.currency,
      dueDate: params.dueDate,
      status: OrderStatus.pending,
      frequency: params.frequency,
      categoryId: params.categoryId,
      notes: params.notes,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    return _repository.create(order);
  }
}
